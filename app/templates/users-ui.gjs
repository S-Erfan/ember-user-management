import UserManagementPage from '../components/users/user-management-page.gjs';
import { t } from 'ember-intl';

<template>
  <UserManagementPage
    @users={{@model.users}}
    @stats={{@model.stats}}
    @eyebrow={{t "common.management"}}
  />
</template>
