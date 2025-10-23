from django.db import models

class Area(models.Model):
    idArea = models.AutoField(primary_key=True)
    # Según el esquema SQL original no hay UNIQUE; añadimos defaults para migraciones seguras
    nombreArea = models.CharField(max_length=255, default='')
    siglas = models.CharField(max_length=100, default='')

    class Meta:
        db_table = 'tb_area'
        verbose_name = 'Área'
        verbose_name_plural = 'Áreas'

    def __str__(self):
        return f"{self.nombreArea} ({self.siglas})"
