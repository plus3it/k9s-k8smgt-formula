# -*- coding: utf-8 -*-
# vim: ft=sls

{%- set skel_dir = '/etc/skel/.config/k9s' %}

Ensure K9S skeleton directory has been removed:
  file.absent:
    - name: '{{ skel_dir }}'
