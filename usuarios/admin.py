from django.contrib import admin
from .models import PerfilUsuario

@admin.register(PerfilUsuario)
class PerfilUsuarioAdmin(admin.ModelAdmin):
    list_display = ('user', 'grupo', 'area')
    search_fields = ('user__username', 'grupo__name', 'area__nombre')
    list_filter = ('grupo', 'area')
    list_per_page = 20

# Register your models here.
