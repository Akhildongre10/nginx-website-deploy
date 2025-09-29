Step-by-Step Deployment

1. Launch an EC2 Instance
Log in to AWS Console > EC2 Dashboard > Launch Instance.
AMI: Amazon Linux 2 (free tier eligible).
Instance Type: t2.micro (free tier).
Key Pair: Create or select an existing one (download PEM file).
Security Group: Create a new one allowing:
Inbound SSH (port 22) from your IP.
Inbound HTTP (port 80) from 0.0.0.0/0 (for web access).
Launch the instance and note its Public IP (e.g., 3.123.45.67).
2. Connect to EC2 and Install Nginx
SSH into the instance:

Run
Copy code
chmod 400 your-key.pem  # Secure the key
ssh -i your-key.pem ec2-user@<PUBLIC-IP>
Update packages and install Nginx:

Run
Copy code
sudo yum update -y
sudo amazon-linux-extras install nginx1 -y
sudo systemctl start nginx
sudo systemctl enable nginx  # Auto-start on boot
Verify Nginx: Visit http://<PUBLIC-IP> in a browser (should show Nginx welcome page).
3. Clone Repo and Prepare Static Files
On the EC2 instance:

Run
Copy code
git clone https://github.com/iam-veeramalla/go-web-app-devops.git
cd go-web-app-devops/static
If the static folder contains your site files (e.g., index.html), copy them to Nginx's default document root:

Run
Copy code
sudo cp -r * /usr/share/nginx/html/
sudo chown -R nginx:nginx /usr/share/nginx/html/  # Set permissions
4. Configure Nginx (Optional for Custom Setup)
Edit Nginx config if needed (e.g., for custom paths):

Run
Copy code
sudo vi /etc/nginx/nginx.conf
Ensure the server block points to /usr/share/nginx/html for root.
Test and reload:

Run
Copy code
sudo nginx -t  # Validate config
sudo systemctl reload nginx
5. Access the Website
Open a browser and navigate to http://<PUBLIC-IP>.
Your static site (e.g., index.html) should now be served via Nginx.
For HTTPS: Use AWS Certificate Manager + Elastic Load Balancer (advanced; not covered here for brevity).
Troubleshooting
Permission Issues: Run sudo chmod -R 755 /usr/share/nginx/html/.
Firewall: Ensure Security Group allows port 80.
Logs: Check sudo tail -f /var/log/nginx/error.log.
