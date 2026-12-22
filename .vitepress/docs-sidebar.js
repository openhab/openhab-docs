// Sidebar of the documentation in the VitePress format (https://vitepress.dev/reference/default-theme-sidebar).
// Links are absolute. Groups without `collapsed` cannot be collapsed.
// CommonJS is required, as the website evaluates this file as a CommonJS module.
module.exports = [
  {
    text: 'Welcome to openHAB',
    items: [
      { text: 'Introduction', link: '/docs/' }
    ]
  },
  {
    text: 'Getting Started',
    items: [
      { text: 'Tutorial Overview', link: '/docs/tutorial/' },
      { text: 'Getting Started - First Steps', link: '/docs/tutorial/first_steps' },
      {
        text: 'Adding Things',
        collapsed: true,
        items: [
          { text: 'Adding Things - Simple', link: '/docs/tutorial/things_simple' },
          { text: 'Adding Things - Intermediate', link: '/docs/tutorial/things_intermediate' },
          { text: 'Adding Things - Advanced', link: '/docs/tutorial/things_advanced' }
        ]
      },
      { text: 'Semantic Model', link: '/docs/tutorial/model' },
      { text: 'Persistence', link: '/docs/tutorial/persistence' },
      {
        text: 'Pages',
        collapsed: true,
        items: [
          { text: 'Pages - Introduction', link: '/docs/tutorial/pages_intro' },
          { text: 'Pages - Overview Page', link: '/docs/tutorial/auto_overview' },
          { text: 'Pages - Item Widgets', link: '/docs/tutorial/item_widgets' },
          { text: 'Pages - Custom Widgets', link: '/docs/tutorial/custom_widgets' }
        ]
      },
      {
        text: 'Rules',
        collapsed: true,
        items: [
          { text: 'Rules - Introduction', link: '/docs/tutorial/rules_introduction' },
          { text: 'Rules - Other Technologies', link: '/docs/tutorial/rules_overview' },
          { text: 'Rules - Basic', link: '/docs/tutorial/rules_basic' },
          { text: 'Rules - Blockly', link: '/docs/tutorial/rules_blockly' },
          { text: 'Rules - Advanced', link: '/docs/tutorial/rules_advanced' },
          { text: 'Rules - Scenes', link: '/docs/tutorial/rules_scenes' }
        ]
      },
      { text: 'Tips and Tricks', link: '/docs/tutorial/tips-and-tricks' }
    ]
  },
  {
    text: 'Installation Guide',
    items: [
      { text: 'Installation Overview', link: '/docs/installation/' },
      { text: 'Linux', link: '/docs/installation/linux' },
      { text: 'Windows', link: '/docs/installation/windows' },
      { text: 'macOS', link: '/docs/installation/macos' },
      { text: 'OpenBSD', link: '/docs/installation/openbsd' },
      {
        text: 'openHABian',
        collapsed: true,
        items: [
          { text: 'openHABian', link: '/docs/installation/openhabian' },
          { text: 'openHABian Troubleshooting', link: '/docs/installation/openhabian-troubleshooting' },
          { text: 'openHABian Backup', link: '/docs/installation/openhabian-backup' },
          { text: 'openHABian Mail Configuration', link: '/docs/installation/openhabian-exim' }
        ]
      },
      { text: 'Armbian', link: '/docs/installation/armbian' },
      { text: 'Docker', link: '/docs/installation/docker' },
      { text: 'Synology DiskStation', link: '/docs/installation/synology' },
      { text: 'Security', link: '/docs/installation/security' },
      { text: 'Reverse Proxy', link: '/docs/installation/reverse-proxy' }
    ]
  },
  {
    text: 'Concepts',
    items: [
      { text: 'Concepts Overview', link: '/docs/concepts/' },
      { text: 'Things', link: '/docs/concepts/things' },
      { text: 'Items', link: '/docs/concepts/items' },
      { text: 'Thing Discovery', link: '/docs/concepts/discovery' },
      { text: 'Audio & Voice', link: '/docs/concepts/audio' },
      { text: 'Units Of Measurement', link: '/docs/concepts/units-of-measurement' },
      {
        text: 'Rules',
        link: '/docs/concepts/rules',
        collapsed: true,
        items: [
          { text: 'Standard Triggers', link: '/docs/concepts/standard-triggers' },
          { text: 'Standard Conditions', link: '/docs/concepts/standard-conditions' },
          { text: 'Standard Actions', link: '/docs/concepts/standard-actions' }
        ]
      }
    ]
  },
  {
    text: 'Configuration Guide',
    items: [
      {
        text: 'Configuration Overview',
        link: '/docs/configuration/',
        collapsed: true,
        items: [
          { text: 'Editors', link: '/docs/configuration/editors' },
          { text: 'Installation of Add-ons', link: '/docs/configuration/addons' },
          { text: 'Things', link: '/docs/configuration/things' },
          { text: 'Items', link: '/docs/configuration/items' },
          { text: 'Persistence', link: '/docs/configuration/persistence' },
          { text: 'Rules DSL', link: '/docs/configuration/rules-dsl' },
          { text: 'Transformations', link: '/docs/configuration/transformations' },
          {
            text: 'Blockly Rules',
            link: '/docs/configuration/blockly/',
            collapsed: true,
            items: [
              { text: 'Items & Things', link: '/docs/configuration/blockly/rules-blockly-items-things' },
              { text: 'Timers & Delays', link: '/docs/configuration/blockly/rules-blockly-timers-and-delays' },
              { text: 'Voice & Multimedia', link: '/docs/configuration/blockly/rules-blockly-voice-and-multimedia' },
              { text: 'Units of Measurements', link: '/docs/configuration/blockly/rules-blockly-uom' },
              { text: 'Date Handling', link: '/docs/configuration/blockly/rules-blockly-date-handling' },
              { text: 'Ephemeris', link: '/docs/configuration/blockly/rules-blockly-ephemeris' },
              { text: 'Notifications', link: '/docs/configuration/blockly/rules-blockly-notifications' },
              { text: 'Persistence', link: '/docs/configuration/blockly/rules-blockly-persistence' },
              { text: 'Value Storage', link: '/docs/configuration/blockly/rules-blockly-value-storage' },
              { text: 'Run & Process', link: '/docs/configuration/blockly/rules-blockly-run-and-process' },
              { text: 'Logging', link: '/docs/configuration/blockly/rules-blockly-logging' },
              { text: 'Standard Extensions', link: '/docs/configuration/blockly/rules-blockly-standard-ext' }
            ]
          },
          {
            text: 'YAML Configuration',
            link: '/docs/configuration/yaml/',
            collapsed: true,
            items: [
              { text: 'Things', link: '/docs/configuration/yaml/things' },
              { text: 'Items', link: '/docs/configuration/yaml/items' },
              { text: 'Tags', link: '/docs/configuration/yaml/tags' },
              { text: 'Rules', link: '/docs/configuration/yaml/rules' },
              { text: 'Rule Templates', link: '/docs/configuration/yaml/ruletemplates' },
              { text: 'Pages', link: '/docs/configuration/yaml/pages' },
              { text: 'Widgets', link: '/docs/configuration/yaml/widgets' },
              { text: 'Sitemaps', link: '/docs/configuration/yaml/sitemaps' }
            ]
          }
        ]
      },
      { text: 'Actions', link: '/docs/configuration/actions' },
      { text: 'JSR223 Scripting', link: '/docs/configuration/jsr223' },
      { text: 'Icons', link: '/docs/configuration/iconsets/classic/' },
      { text: 'Services', link: '/docs/configuration/services' },
      { text: 'Multimedia', link: '/docs/configuration/multimedia' },
      { text: 'REST API', link: '/docs/configuration/restdocs' },
      { text: 'WebSocket API', link: '/docs/configuration/websocket' },
      { text: 'API Token Generation', link: '/docs/configuration/apitokens' },
      {
        text: 'Agentic AI',
        link: '/docs/configuration/agentic-ai/',
        collapsed: true,
        items: [
          { text: 'Creating an API Token', link: '/docs/configuration/agentic-ai/api-token' },
          { text: 'Storing the Token Securely', link: '/docs/configuration/agentic-ai/secure-storage' },
          { text: 'Injecting the Token', link: '/docs/configuration/agentic-ai/harness' },
          { text: 'Best Practices', link: '/docs/configuration/agentic-ai/best-practices' },
          { text: 'Examples', link: '/docs/configuration/agentic-ai/examples' }
        ]
      },
      { text: 'Migration from openHAB 2', link: '/docs/configuration/migration/' }
    ]
  },
  {
    text: 'Main UI',
    items: [
      { text: 'Overview', link: '/docs/mainui/' },
      { text: 'Chat', link: '/docs/mainui/chat' },
      {
        text: 'Settings',
        link: '/docs/mainui/settings/',
        collapsed: true,
        items: [
          { text: 'Things', link: '/docs/mainui/settings/things' },
          { text: 'Model', link: '/docs/mainui/settings/model' },
          { text: 'Items', link: '/docs/mainui/settings/items' },
          { text: 'Pages', link: '/docs/mainui/settings/pages' },
          { text: 'Transformations', link: '/docs/mainui/settings/transformations' },
          { text: 'Persistence', link: '/docs/mainui/settings/persistence' },
          { text: 'Rules', link: '/docs/mainui/settings/rules' },
          { text: 'Scenes', link: '/docs/mainui/settings/scenes' },
          { text: 'Scripts', link: '/docs/mainui/settings/scripts' },
          { text: 'Schedule', link: '/docs/mainui/settings/schedule' }
        ]
      },
      { text: 'Add-on Store', link: '/docs/mainui/addons' },
      {
        text: 'Developer Tools',
        link: '/docs/mainui/developer/',
        collapsed: true,
        items: [
          { text: 'Developer Sidebar', link: '/docs/mainui/developer/sidebar' },
          { text: 'Widgets', link: '/docs/mainui/developer/widgets' },
          { text: 'Log Viewer', link: '/docs/mainui/developer/log-viewer' }
        ]
      },
      { text: 'Help & About', link: '/docs/mainui/about' }
    ]
  },
  {
    text: 'User Interface Guide',
    items: [
      { text: 'User Interface Design Overview', link: '/docs/ui/' },
      { text: 'Sitemaps', link: '/docs/ui/sitemaps' },
      {
        text: 'Pages',
        collapsed: true,
        items: [
          {
            text: 'Layout Pages',
            link: '/docs/ui/layout-pages',
            collapsed: true,
            items: [
              { text: 'Responsive Layouts', link: '/docs/ui/layout-pages-responsive' },
              { text: 'Fixed Layouts', link: '/docs/ui/layout-pages-fixed' }
            ]
          },
          { text: 'Map Pages', link: '/docs/ui/map-pages' },
          { text: 'Floorplan Pages', link: '/docs/ui/floorplan-pages' },
          { text: 'Tabbed Pages', link: '/docs/ui/tabbed-pages' },
          { text: 'Chart Pages', link: '/docs/ui/chart-pages' },
          { text: 'Building Pages', link: '/docs/ui/building-pages' }
        ]
      },
      {
        text: 'Creating Personal Widgets',
        link: '/docs/ui/personal-widgets',
        collapsed: true,
        items: [
          { text: 'Widget Expressions & Variables', link: '/docs/ui/widget-expressions-variables' },
          { text: 'Styling Pages & Widgets', link: '/docs/ui/css-pages-widgets' }
        ]
      },
      { text: 'Component Reference', link: '/docs/ui/components/' },
      { text: 'HABPanel', link: '/docs/ui/habpanel/habpanel' },
      { text: 'Android App', link: '/docs/apps/android' },
      { text: 'iOS App', link: '/docs/apps/ios' },
      { text: 'Sailfish OS App', link: '/docs/apps/sailfishos/' },
      { text: 'Garmin App', link: '/docs/apps/garmin/' },
      { text: 'Windows 10 App', link: '/docs/apps/windows' }
    ]
  },
  {
    text: 'Ecosystem',
    items: [
      { text: 'Amazon Alexa', link: '/docs/ecosystem/alexa/' },
      { text: 'Google Assistant', link: '/docs/ecosystem/google-assistant/' },
      { text: 'Apple HomeKit', link: '/addons/integrations/homekit/' },
      { text: 'openHAB Cloud', link: '/addons/integrations/openhabcloud/' }
    ]
  },
  {
    text: 'Administration Guide',
    items: [
      { text: 'Advanced Functionality and Administrative Tasks', link: '/docs/administration/' },
      { text: 'The Console', link: '/docs/administration/console' },
      { text: 'Runtime Commands', link: '/docs/administration/runtime' },
      { text: 'Bundle Management', link: '/docs/administration/bundles' },
      { text: 'Logging', link: '/docs/administration/logging' },
      { text: 'JsonDB Storage', link: '/docs/administration/jsondb' },
      { text: 'Serial Port Configuration', link: '/docs/administration/serial' }
    ]
  },
  {
    text: 'Developer Guide',
    collapsed: true,
    items: [
      { text: 'Overview & Introduction', link: '/docs/developer/' },
      {
        text: 'IDEs',
        collapsed: true,
        items: [
          { text: 'Eclipse IDE', link: '/docs/developer/ide/eclipse' },
          { text: 'IntelliJ', link: '/docs/developer/ide/intellij' },
          { text: 'Visual Studio Code', link: '/docs/developer/ide/vscode' },
          { text: 'Generic IDEs hints', link: '/docs/developer/ide/generic' },
          { text: 'Karaf debugging', link: '/docs/developer/ide/karaf' }
        ]
      },
      { text: 'Coding Guidelines', link: '/docs/developer/guidelines' },
      { text: 'Add-ons', link: '/docs/developer/addons/' },
      { text: 'Bindings', link: '/docs/developer/bindings/' },
      { text: 'Automation Modules', link: '/docs/developer/module-types/' },
      { text: 'Transformations / Profiles', link: '/docs/developer/transformations/' },
      { text: 'IO Services', link: '/docs/developer/ioservices/' },
      { text: 'Persistence Service', link: '/docs/developer/persistence/' },
      { text: 'Audio & Voice', link: '/docs/developer/audio/' }
    ]
  },
  {
    text: 'Developer Appendix',
    collapsed: true,
    items: [
      { text: 'Build System', link: '/docs/developer/buildsystem' },
      { text: 'OSGi', link: '/docs/developer/osgi/osgi' },
      { text: 'Framework Tools', link: '/docs/developer/utils/tools' },
      { text: 'Internationalization', link: '/docs/developer/utils/i18n' },
      { text: 'Event Bus', link: '/docs/developer/utils/events' },
      { text: 'Writing tests', link: '/docs/developer/tests' },
      { text: 'Contribution', link: '/docs/developer/contributing' },
      { text: 'Governance', link: '/docs/developer/governance' },
      { text: 'Javadoc', link: 'https://openhab.org/javadoc/latest/' }
    ]
  }
]
