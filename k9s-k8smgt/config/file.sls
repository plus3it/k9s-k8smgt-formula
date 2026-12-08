# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_package_install = tplroot ~ '.package.install' %}

include:
  - {{ sls_package_install }}
{%- if grains.kernel == "Linux" %}
  - k9s-k8smgt.config.lin_file
{%- elif grains.kernel == "Windows" %}
  - k9s-k8smgt.config.win_file
{%- endif %}
