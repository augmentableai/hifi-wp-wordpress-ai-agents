<?php
/**
 * HiFi-WP uninstall handler.
 *
 * Intentionally conservative for beta V3: removes only V3-owned options.
 * Legacy option names are left in place because they may belong to old plugins
 * or be useful for rollback.
 */

if ( ! defined( 'WP_UNINSTALL_PLUGIN' ) ) {
    die;
}

delete_option( 'hfbots_v3_options' );
