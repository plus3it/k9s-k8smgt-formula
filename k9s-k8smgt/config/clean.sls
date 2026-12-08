# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - k9s-k8smgt.config.lin_clean
{%- elif grains.kernel == "Windows" %}
  - k9s-k8smgt.config.win_clean
{%- endif %}

