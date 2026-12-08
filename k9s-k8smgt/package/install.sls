# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - k9s-k8smgt.package.lin_install
{%- elif grains.kernel == "Windows" %}
  - k9s-k8smgt.package.win_install
{%- endif %}
