
# Incompleate Notes

1). postgresql

3.)/etc/sysctl.d

4.)apt 

5.) openSSL


# --------------------------------------------------------------------------------------------------------------------------------------------------------------


# IMPORTANT
## most of the commads here work with debian/ubuntu based systems
## but if any of them have service in them that is a systemd altertive
## service and systemctl have many difference so i made a table

| Aspect | `service` | `systemctl` |
| :--- | :--- | :--- |
| **Syntax** | `service <name> <action>` | `systemctl <action> <name>` |
| **Example** | `service nginx restart` | `systemctl restart nginx` |
| **Multiple services** | One at a time | `systemctl restart nginx php-fpm` |
| **Unit suffix** | Not applicable | Optional (`.service`) |
| **Requires root** | Yes | Yes |
| **Works without systemd** | Yes (init scripts) | No |
| **Common actions** | `start`, `stop`, `restart`, `status` | `start`, `stop`, `restart`, `enable`, `disable`, `status` |   
