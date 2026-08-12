<!-- Copyright (C) 2012-2026 Zammad Foundation, https://zammad-foundation.org/ -->

<script setup lang="ts">
import { useApplicationStore } from '#shared/stores/application.ts'

const application = useApplicationStore()
</script>

<template>
  <footer
    class="mt-8 flex w-full max-w-md items-center justify-center border-t border-gray-600 py-2.5 align-middle leading-4 font-medium text-gray"
  >
    <img
      v-if="application.hasCustomProductBranding"
      :src="'/assets/images/icons/logo.svg'"
      :alt="$t('Logo')"
      class="ltr:mr-1 rtl:ml-1 h-6 w-6"
    />
    <span class="font-medium">TopTech Helpdesk</span>
  </footer>
</template>
