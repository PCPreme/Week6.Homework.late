Class 7 Notes (11.18.25)


Objective: Create a working Application Load Balancer that shows the different availability zones in your network region using Terraform. Starting from your VPC and including your ASG, also include your .gitignore files and state files. 
Network Architecture (us-east-1 -- North Virginia)

10.77.0.0/16 - Root

10.77.1.0/24 - Public A
10.77.2.0/24 - Public B
10.77.3.0/24 - Public C

10.77.11.0/24 - Private A
10.77.12.0/24 - Private B
10.77.13.0/24 - Private C

Build Notes:

1. VPC and more import your files from Terraform from 0-7. From there, the rest can be done on Terraform. Use the console for visualization.  

2. Security Groups, one inbound rule, port 80 for your target group 1 and security group 1, then create another security group for the load balancer with inbound rules, port 80, all IPv4. Connect it to your Terraform VPC.

3. EC2 build it via code, similar to how you would do it via the console. 

4. Launch Template - do not associate a subnet or availability zone with the launch template. Make sure they say "do not include in launch template." Create a launch template from the launch template pane. Select the necessary options. Under security groups, select your target group security groups for this. Under user data upload Theo's EC2 script. Next, create the launch template. **In terraform user_data = filebase64("./user_data.sh").**

5. Target Groups - create a target group, name it whatever in instance type, choose port 80, and only IPv4.  Select the VPC you created. Health check is HTTP; create tags if you want. Create the target group. 

6. Load Balancer = (Public) - create an application load balancer (ALB) in the load balancer pane. Make it internet-facing, select IPv4, and under network, select your VPC from Terraform. Select your AZ in the subnet section, choose only public subnets, and ensure all nodes are public. Under security groups, select your load balancer security group. For listeners, choose port 80, forward to target groups, set weight to 1, and then create the load balancers. This creates a single DNS name.

7. Auto Scaling Group = (Private) - Create an auto scaling group and name it whatever, select the launch template EC2 created earlier. Leave the version default. Under network, choose your Terraform VPC. For AZ, select all of your private subnets. Only leave the distribution as is (balanced best effort). Attach to an existing load balancer in the load balancing option, select a load balancing target group, and set the metric type to average CPU if you're not using CloudWatch. Health checks turn on for your sanity (300 seconds). Leave the rest as default, not for the EBS option. Under configure group size, select the desired capacity: min 3, max 9. For automatic scaling, select the target tracking policy and set the target value to 75. instance maintenance policy leave as if, and the rest leave as default. You can add tags and create your auto scaling group. Make sure to select the cost control option.

8. Take down the order auto scaling group, load balancers, listeners, target groups, launch templates, and security groups. Since this was done via Terraform, you can type terraform destroy to save yourself the headache. 
