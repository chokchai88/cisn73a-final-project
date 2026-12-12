# Evidence screenshots

Add screenshots after the final V2 change set is executed and verified. The assignment asks for screenshots proving the completed deployments, healthy app URL, cost estimate, and cleanup.

Suggested filenames:

- `part-a-architecture-resources.png`
- `part-b-beanstalk-health-and-versions.png`
- `part-c-cloudformation-complete-and-outputs.png`
- `app-url-200.png`
- `pricing-calculator-export.png`
- `cleanup-empty-ec2-instances.png`

Before committing, inspect every screenshot and remove any credentials, access keys, session tokens, or personal information you do not want public. Include an empty EC2 Instances screenshot only after the resources are deleted.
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
