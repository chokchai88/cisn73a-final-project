# AWS Web Application Deployment Project

A small Python Flask application deployed three ways: (A) EC2 resources configured directly, (B) AWS Elastic Beanstalk, and (C) AWS CloudFormation managing an Elastic Beanstalk environment.

## Architecture

![AWS architecture](diagrams/step4-architecture.svg)
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="880" viewBox="0 0 1200 880">
<defs>
 <marker id="arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth"><path d="M0,0 L0,6 L9,3 z" fill="#44546a"/></marker>
 <marker id="dasharrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth"><path d="M0,0 L0,6 L9,3 z" fill="#9b3f3f"/></marker>
 <style>text{font-family:Arial,sans-serif;fill:#172b4d}.title{font-size:28px;font-weight:bold}.head{font-size:20px;font-weight:bold}.body{font-size:17px}.small{font-size:15px}.box{stroke-width:2}</style>
</defs>
<rect width="1200" height="880" fill="#ffffff"/>
<text x="600" y="45" text-anchor="middle" class="title">AWS Elastic Beanstalk + CloudFormation Architecture</text>
<rect x="455" y="80" width="290" height="70" rx="16" fill="#e8f3ff" stroke="#4a86c5" class="box"/>
<text x="600" y="123" text-anchor="middle" class="head">Users / Web Browser</text>
<text x="600" y="180" text-anchor="middle" class="small">HTTP requests</text>
<line x1="600" y1="150" x2="600" y2="225" stroke="#44546a" stroke-width="3" marker-end="url(#arrow)"/>
<rect x="100" y="215" width="1000" height="460" rx="22" fill="#f7fafc" stroke="#64748b" stroke-width="2" stroke-dasharray="10 7"/>
<text x="130" y="250" class="head">Application VPC</text>
<rect x="365" y="275" width="470" height="105" rx="16" fill="#ffe8cc" stroke="#d79b00" class="box"/>
<text x="600" y="310" text-anchor="middle" class="head">Application Load Balancer</text>
<text x="600" y="340" text-anchor="middle" class="body">Public listener: HTTP :80</text>
<text x="600" y="365" text-anchor="middle" class="small">Health checks send traffic to healthy instances</text>
<rect x="205" y="430" width="790" height="205" rx="18" fill="#f5eff8" stroke="#9673a6" stroke-width="2"/>
<path d="M223 430 H977 Q995 430 995 448 V470 H205 V448 Q205 430 223 430Z" fill="#e1d5e7" stroke="#9673a6" stroke-width="2"/>
<text x="600" y="458" text-anchor="middle" class="head">Auto Scaling Group · minimum 2 instances</text>
<rect x="250" y="490" width="310" height="120" rx="14" fill="#fff" stroke="#6c8ebf" stroke-width="2"/>
<text x="405" y="520" text-anchor="middle" class="head">Availability Zone A</text>
<rect x="315" y="540" width="180" height="52" rx="10" fill="#d5e8d4" stroke="#82b366" stroke-width="2"/>
<text x="405" y="563" text-anchor="middle" class="body">EC2 instance 1</text><text x="405" y="583" text-anchor="middle" class="small">Python web app</text>
<rect x="640" y="490" width="310" height="120" rx="14" fill="#fff" stroke="#6c8ebf" stroke-width="2"/>
<text x="795" y="520" text-anchor="middle" class="head">Availability Zone B</text>
<rect x="705" y="540" width="180" height="52" rx="10" fill="#d5e8d4" stroke="#82b366" stroke-width="2"/>
<text x="795" y="563" text-anchor="middle" class="body">EC2 instance 2</text><text x="795" y="583" text-anchor="middle" class="small">Python web app</text>
<path d="M485 380 V405 H405 V535" fill="none" stroke="#44546a" stroke-width="3" marker-end="url(#arrow)"/>
<path d="M715 380 V405 H795 V535" fill="none" stroke="#44546a" stroke-width="3" marker-end="url(#arrow)"/>
<rect x="190" y="700" width="820" height="75" rx="15" fill="#fff2cc" stroke="#d6b656" stroke-width="2"/>
<text x="600" y="730" text-anchor="middle" class="head">Elastic Beanstalk manages the environment</text>
<text x="600" y="756" text-anchor="middle" class="body">Application deployment · Load balancer · Auto Scaling · instance health</text>
<rect x="315" y="805" width="570" height="65" rx="15" fill="#f8cecc" stroke="#b85450" stroke-width="2"/>
<text x="600" y="832" text-anchor="middle" class="head">AWS CloudFormation stack</text>
<text x="600" y="855" text-anchor="middle" class="small">Declares AWS::ElasticBeanstalk::Environment and creates/updates it</text>
<line x1="600" y1="805" x2="600" y2="778" stroke="#9b3f3f" stroke-width="3" stroke-dasharray="8 6" marker-end="url(#dasharrow)"/>
</svg>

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

