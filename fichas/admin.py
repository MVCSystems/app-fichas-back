from django.contrib import admin
from .models import Area

@admin.register(Area)
class AreaAdmin(admin.ModelAdmin):
    list_display = ('idArea', 'nombreArea', 'siglas')
    search_fields = ('nombreArea', 'siglas')
    list_per_page = 10