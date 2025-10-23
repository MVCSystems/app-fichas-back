from django.contrib.auth.models import Group, Permission
from django.contrib.contenttypes.models import ContentType
from fichas.models import Ficha

# Ejecuta esto con: uv run python manage.py shell < backend/usuarios/init_roles.py

def run():
    # Crear grupos
    admin_group, _ = Group.objects.get_or_create(name='Administrador')
    tecnico_group, _ = Group.objects.get_or_create(name='Tecnico')
    usuario_group, _ = Group.objects.get_or_create(name='Usuario')

    # Permisos del modelo Ficha
    content_type = ContentType.objects.get_for_model(Ficha)
    perm_view = Permission.objects.get(codename='view_ficha', content_type=content_type)
    perm_add = Permission.objects.get(codename='add_ficha', content_type=content_type)
    perm_change = Permission.objects.get(codename='change_ficha', content_type=content_type)
    perm_delete = Permission.objects.get(codename='delete_ficha', content_type=content_type)

    # Asignar permisos
    admin_group.permissions.set([perm_view, perm_add, perm_change, perm_delete])
    tecnico_group.permissions.set([perm_view, perm_add, perm_change])
    usuario_group.permissions.set([perm_view])
    print('✅ Grupos y permisos configurados correctamente.')

run()
