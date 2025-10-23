from django.db import models
from django.contrib.auth.models import User, Group
from fichas.models import Area

class PerfilUsuario(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE)
    grupo = models.ForeignKey(Group, on_delete=models.PROTECT)
    # Referenciar explícitamente la PK personalizada 'idArea'
    area = models.ForeignKey(Area, to_field='idArea', on_delete=models.PROTECT)

    def __str__(self):
        return f"{self.user.username} ({self.grupo.name}) - {self.area.nombreArea}"

    @staticmethod
    def crear_usuario(username, email, password, grupo_nombre, area_nombre):
        user = User.objects.create_user(username=username, email=email, password=password)
        grupo, _ = Group.objects.get_or_create(name=grupo_nombre)
        area, _ = Area.objects.get_or_create(nombreArea=area_nombre)
        user.groups.add(grupo)
        perfil = PerfilUsuario.objects.create(user=user, grupo=grupo, area=area)
        return perfil