# AWS Web Application Deployment Project

A small Python Flask application deployed three ways: (A) EC2 resources configured directly, (B) AWS Elastic Beanstalk, and (C) AWS CloudFormation managing an Elastic Beanstalk environment.

## Architecture

![AWS architecture](diagrams/step4-architecture.svg)

Users send HTTP requests to a public Application Load Balancer. The load balancer routes traffic to a target group with EC2 instances in two Availability Zones. An Auto Scaling group maintains at least two instances. Elastic Beanstalk manages the application environment; CloudFormation declares and updates that environment as a stack.

## Repository contents

- `app/`: Flask application source and dependency list.
- `part-a/launch-template-user-data.sh`: User data reference for bootstrapping the same app on Amazon Linux 2023. Confirm it matches the exact user data used in the Part A Launch Template before presenting it as historical evidence.
- `cloudformation/template.yaml`: CloudFormation template for the existing Elastic Beanstalk application and version.
- `diagrams/`: editable diagrams.net source and SVG image.
- `reports/`: project report draft.
- `evidence/`: screenshots to add after final health, URL, calculator estimate, and cleanup are verified.

The small Flask source and Part A user data in this package were reconstructed from the project details available here. Compare them with the exact source and Launch Template user data used in AWS before publishing or claiming they are byte-for-byte the original files.

## Deploy the app to Elastic Beanstalk

1. In `app/`, create an application bundle ZIP with the application files at the ZIP root, not inside a nested folder:
   `zip app.zip application.py requirements.txt`
2. Upload `app.zip` as an application version to the Elastic Beanstalk application `final-project-webabb` in `us-west-2`.
3. Verify that the uploaded ZIP is valid and contains both files at its top level. Keep the version label and template `VersionLabel` identical.
4. Create or update the CloudFormation stack using `cloudformation/template.yaml`. The template expects the Elastic Beanstalk application, application version, and instance profile to already exist.
5. Check that the stack reaches `CREATE_COMPLETE` or `UPDATE_COMPLETE`, then open the `ApplicationURL` output and confirm the app page loads.

The template defaults to `t3.micro`, requests a load-balanced environment with a minimum of two and maximum of four instances, and uses a rolling deployment policy with 50% batch size. Adjust the version label if using a different verified application version.

## Deployment comparison

- **EC2 by hand:** most direct control of the launch template, load balancer, target group, listener, and Auto Scaling group; more setup and more manual coordination.
- **Elastic Beanstalk:** deploys app versions and coordinates the environment resources with less infrastructure setup.
- **CloudFormation:** describes the environment as code, supports change-set review, and makes infrastructure repeatable when the template and app artifact are versioned together.

## Monitoring and troubleshooting

Check Elastic Beanstalk health and Events, deployment history, the application URL, EC2 instance health, and `eb-engine.log`. A `CREATE_COMPLETE` CloudFormation stack does not prove the application is healthy. The project log showed an application staging error caused by an invalid ZIP bundle, which led to HTTP 503 responses. Validate the ZIP before upload and test the URL after deployment.

Recommended alarms: Application Load Balancer `HTTPCode_Target_5XX_Count` greater than zero for 2 of 3 one-minute periods, and `HealthyHostCount` below 1 for 2 consecutive periods.

## Cost and cleanup

The report contains an illustrative monthly planning estimate. Replace it with an exported estimate from AWS Pricing Calculator before submission. After capturing evidence, follow the assignment cleanup list: delete the Part C stack, terminate the Part B environment and its S3 bucket, delete Part A resources, verify that EC2 instances and load balancers are gone, and then end the lab. Do not leave resources running unnecessarily.

## Evidence checklist

See `evidence/README.md`. Do not publish console screenshots containing credentials, access keys, or session tokens.

## AI use note

AI assistance was used to draft and organize the README, deployment notes, architecture description, and report. The project owner reviewed and must verify all AWS settings, application results, prices, and screenshots before submission.

