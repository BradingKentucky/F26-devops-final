# How to build and run the Docker container.

- Build and run the rocker
 ```
docker build -t url-shortener .

docker run -d --{name} url-shortener -p 3000:3000 url-shortener

 ```

# How to configure the Ansible inventory and any required collections.

- collections

```
ansible-galaxy collection install community.docker
```

- what your [...].ini should look like

```
[worker]
{ip of computer your connecting to} ansible_user={your username} ansible_ssh_private_key_file=/home/{your username}/GCP_Internal

```

# How to execute the Ansible playbook.

```
ansible-playbook -i {name}.ini deploy.yml

```

# How to verify the deployed application using curl.

```
curl -i http://localhost:3000/                # test 1
curl -i -X POST http://localhost:3000/api/shorten -H 'Content-Type: application/json' -d '{"url":"https://example.com"}'   # test 2
# same command again                          # test 3
curl -i http://localhost:3000/<code>          # test 4
curl -i -X POST http://localhost:3000/api/shorten -H 'Content-Type: application/json' -d '{"url":"not-a-url"}'             # test 5

```

# AI usage
- USED

    I used Deepseek v4.1 Flash so that it could have access to files and the final_exam.md so that it can better help me understand problems, and provide assistance in solving them.

- ASSISTANCE

    AI was used to generate a template ansible file to be filled in, recommend a depednecy to make the ansible file easier to write, and some bug fixes in the ansible file.

- VERIFIED

    I verified it's output by compareing it to my past ansible files, online documentation, and not letting it type any code or run any code by itself
