# Домашнее задание к занятию "`Введение в Terraform`" - `Белов Михаил`

### Чек-лист готовности к домашнему заданию

1. Скачайте и установите **Terraform** версии >=1.12.0 . Приложите скриншот вывода команды ```terraform --version```.
![Terraform version](/img/terraform_version.png)
2. Скачайте на свой ПК этот git-репозиторий. Исходный код для выполнения задания расположен в директории **01/src**.
![Repository cloned](/img/repository_cloned.png)
3. Убедитесь, что в вашей ОС установлен docker.
![Docker version](/img/Docker_version.png)

### Задание 1

1. Перейдите в каталог [**src**](https://github.com/netology-code/ter-homeworks/tree/main/01/src).
```
cd 01/src
```
`В файле main.tf изменил версию Terraform c "~>1.12.0" на ">=1.12.0"`

Скачайте все необходимые зависимости, использованные в проекте.
```
terraform init
```
![terraform init](/img/terraform_init.png)

2. Изучите файл **.gitignore**. В каком terraform-файле, согласно этому .gitignore, допустимо сохранить личную, секретную информацию?(логины,пароли,ключи,токены итд)

`Согласно файлу .gitignore, для хранения секретов предназначен файл "personal.auto.tfvars"`

3. Выполните код проекта. 
```
terraform plan
terraform apply
```
![terraform apply](/img/terraform_apply.png)

Найдите  в state-файле секретное содержимое созданного ресурса **random_password**, пришлите в качестве ответа конкретный ключ и его значение.

`Файл` **terraform.tfstate** `содержит следующую пару ключ-значение, которая была создана:`
```
"result": "uHR5LOR9M4clrRAa"
```

4. Раскомментируйте блок кода, примерно расположенный на строчках 29–42 файла **main.tf**.
```
resource "docker_image" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "1nginx" {
  image = docker_image.nginx.image_id
  name  = "example_${random_password.random_string_FAKE.resulT}"

  ports {
    internal = 80
    external = 9090
  }
}
```
Выполните команду ```terraform validate```. Объясните, в чём заключаются намеренно допущенные ошибки. 

![Resourse name missing](/img/resourse_name_missing.png)
![Required attribute](/img/required_attribute.png)

`Отсутствует имя ресурса. Согласно документации провайдера, имя является обязательным аттрибутом данного ресурса`

![Name failed](/img/name_failed.png)

`Имя ресурса не может начинаться с цифры`

![Fake parametres](/img/fake_parameteres.png)

`Неверное имя параметров` **random_string_FAKE.resulT** `вместо` **random_string.result** 

Исправьте их.

5. Выполните код. 

```
terraform validate
terraform plan
terraform apply
```
![Docker terraform apply](/img/docker_terraform_apply.png)
В качестве ответа приложите: исправленный фрагмент кода и вывод команды ```docker ps```.

`Исправленный фрагмент кода:`
```
resource "docker_image" "nginx"{
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "example_${random_password.random_string.result}"

  ports {
    internal = 80
    external = 9090
  }
}
```
```
docker ps
```
![docker ps](/img/docker_ps.png)

6. Замените имя docker-контейнера в блоке кода на ```hello_world```. Не перепутайте имя контейнера и имя образа. Мы всё ещё продолжаем использовать name = "nginx:latest". Выполните команду ```terraform apply -auto-approve```.

Объясните своими словами, в чём может быть опасность применения ключа  ```-auto-approve```. Догадайтесь или нагуглите зачем может пригодиться данный ключ?

`Ключ -auto-approve применяется для выполнения команды terraform apply без подтверждения запланированных действий. Это может быть чревато допущением ошибок при строительстве инфраструктуры. С этой же целью (защита от ошибок) существует команда terraform plan`.

`Данная команда уместна для автоматического выполнения terraform apply в скриптах, когда не предполагается интерактивный режим (аналог ключа -y в командах *nix)`

В качестве ответа дополнительно приложите вывод команды `docker ps`

![docker ps](/img/docker_ps_2.png)

7. Уничтожьте созданные ресурсы с помощью **terraform**. Убедитесь, что все ресурсы удалены.
```
terraform destroy
```
![terraform destroy](/img/terraform_destroy.png)

Приложите содержимое файла **terraform.tfstate**.
```
{
  "version": 4,
  "terraform_version": "1.14.3",
  "serial": 16,
  "lineage": "f5d00625-e714-d50b-629a-0f4dc1cf1067",
  "outputs": {},
  "resources": [],
  "check_results": null
}
```

8. Объясните, почему при этом не был удалён docker-образ **nginx:latest**. Ответ **ОБЯЗАТЕЛЬНО НАЙДИТЕ В ПРЕДОСТАВЛЕННОМ КОДЕ**, 

`В описании ресурса "docker_image" присутствует параметр, позволяющий сохранять образ локально, после удаления контейнера:`
```
keep_locally = true
```
а затем **ОБЯЗАТЕЛЬНО ПОДКРЕПИТЕ** строчкой из документации [**terraform провайдера docker**](https://library.tf/providers/kreuzwerker/docker/latest).  (ищите в классификаторе resource docker_image )

![Image keep locally](/img/keep_locally_image.png)
---

### Задание 2*

1. Создайте в облаке ВМ. Сделайте это через web-консоль, чтобы не слить по незнанию токен от облака в github(это тема следующей лекции). Если хотите - попробуйте сделать это через terraform, прочитав документацию yandex cloud. Используйте файл ```personal.auto.tfvars``` и гитигнор или иной, безопасный способ передачи токена!

![VM in YC](/img/vm_in_yc.png)

2. Подключитесь к ВМ по ssh и установите стек docker
```
ssh -l mike <IP-VM>
docker --version
```
![Docker version](/img/docker_version.png)

3. Найдите в документации docker provider способ настроить подключение terraform на вашей рабочей станции к remote docker context вашей ВМ через ssh.

`Создать на локальной машине контекст:`
```
docker context create yc-remote \
  --docker "host=ssh://mike@<IP-remote>" \
  --description "Yandex Cloud VM"
```
`Проверить созданный контекст:`
```
docker context ls
```
![Docker context list](/img/docker_ccontext_ls.png)

`Переключиться на созданный контекст:`
```
docker context use yc-remote
```
`Проверить нахождение в контексте:`
```
docker info
```
![docker info](/img/docker_info.png)

`На удаленной машине добавить пользователя mike в группу docker:`
```
sudo usermod -aG docker mike
newgrp docker  # или перелогин
docker ps
```

`В файле main.tf заполнить блок provider "docker":`
```
provider "docker" {
  host = "ssh://mike@<IP-remote>"
}
```
`Запуск Terraform:`
```
terraform init
terraform apply
```
`На удаленной машине проверить запущенный контейнер:`
```
docker ps
```
![Container in YC](/img/container_in_yc.png)

4. Используя terraform и  remote docker context, скачайте и запустите на вашей ВМ контейнер ```mysql:8``` на порту ```127.0.0.1:3306```, передайте ENV-переменные. Сгенерируйте разные пароли через random_password и передайте их в контейнер, используя интерполяцию из примера с nginx.(```name  = "example_${random_password.random_string.result}"```  , двойные кавычки и фигурные скобки обязательны!) 
```
    environment:
      - "MYSQL_ROOT_PASSWORD=${...}"
      - MYSQL_DATABASE=wordpress
      - MYSQL_USER=wordpress
      - "MYSQL_PASSWORD=${...}"
      - MYSQL_ROOT_HOST="%"
```
`Внести изменения в файл ` [main.tf](/01/src/main.tf)`.`
`Обновить зависимости в связи с добавлением нового провайдера:`
```
terraform init -upgrade
```
`Запустить Terraform:`
```
terraform plan
terraform apply
```
![MySQL container](/img/mysql_container.png)
5. Зайдите на вашу ВМ, подключитесь к контейнеру и проверьте наличие секретных env-переменных с помощью команды ```env```. 
```
docker exec -it <container_id> /bin/bash
env
```
![env](/img/env.png)
Запишите ваш финальный код в репозиторий.
`Удалить инфраструктуру:`
```
terraform destroy
```

---

### Задание 3*

1. Установите [opentofu](https://opentofu.org/)(fork terraform с лицензией Mozilla Public License, version 2.0) любой версии
```
curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh -o install-opentofu.sh

chmod +x install-opentofu.sh

./install-opentofu.sh --install-method deb
```
![Opentofu version](/img/tofu_version.png)

`Для подключения репозиториев Opentofu необходимо создать в домашней директории файл .tofurc:`
```
provider_installation {
  network_mirror {
    url     = "https://terraform-mirror.yandexcloud.net/"
    include = ["registry.terraform.io/*/*"]
  }
  direct {
    exclude = ["registry.terraform.io/*/*"]
  }
}
```
`В блоке terraform файла` [main.tf](/01/src_tofu/main.tf) `для каждого описанного провайдера в параметр source необходимо добавить префикс registry.terraform.io/`

2. Попробуйте выполнить тот же код с помощью ```tofu apply```, а не terraform apply.
![tofu apply](/img/tofu_apply.png)
![tofu apply-2](/img/tofu_apply-2.png)

`Удалить инфраструктуру:`
```
tofu destroy
```