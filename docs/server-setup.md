# Конфигурация виртуальной машины devops-vm

## 1. Параметры машины
- Операционная система: Ubuntu Server 24.04 LTS
- Объём оперативной памяти: 2048 МБ
- Количество ядер: 2
- Диск: 25 ГБ, динамически расширяемый

## 2. Сетевые интерфейсы
| Тип | Адрес | Назначение |
|-----|-------|------------|
| NAT | 172.18.65.123/20 | доступ в интернет, проброс порта SSH |
| host-only | 192.168.56.101 | доступ с хоста по имени devops.local |

## 3. Правило проброса портов
- Порт хостовой системы: 2222
- Порт гостевой системы: 2222 (sshd)

## 4. Учётные записи
| Имя | Группы | Аутентификация |
|-----|--------|----------------|
| student | student, sudo, adm | пароль (локальный вход) |
| devops | devops, sudo | только ключ ~/.ssh/devops_vm |

## 5. Служба SSH
- Порт: 2222
- Файл дополнительной конфигурации: /etc/ssh/sshd_config.d/99-hardening.conf
- Изменённые директивы: PermitRootLogin no, PasswordAuthentication no,
  PubkeyAuthentication yes, PermitEmptyPasswords no, MaxAuthTries 3,
  LoginGraceTime 30, AllowUsers devops, X11Forwarding no,
  ClientAliveInterval 300, ClientAliveCountMax 2

## 6. Правила межсетевого экрана
- Политики по умолчанию: deny incoming, allow outgoing, deny routed
- Правила: 80/tcp ALLOW (HTTP), 443/tcp ALLOW (HTTPS),
  2222/tcp LIMIT (SSH rate-limited)
- Логирование: medium

## 7. Снимки состояния
- 01-clean-install — после установки и обновления системы
- 02-keys-configured — после настройки ключевой аутентификации
- 03-ssh-hardened — после усиления SSH и настройки UFW
