<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Twitch</title>
  <desc>Twitch's Glitch mark on its disc: the disc in the theme's main color, the mark pale with its window and eyes cut out of it, and a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(0.84) translate(-256 -256)">
    <g transform="translate(1.407 1.407) scale(2.81)">
      <!-- The disc, and its one hard shadow, as Hype's slides. -->
      <circle cx="90.6" cy="90.6" r="91.1" fill="{{ icon_shadow }}" transform="translate(0 3)"/>
      <circle cx="90.6" cy="90.6" r="91.1" fill="url(#main)"/>
      <!-- The Glitch mark, pale; its window and eyes are holes back to the disc. -->
      <g transform="translate(45.8 43) scale(1.4)" fill="{{ icon_paper }}" fill-rule="evenodd">
        <path d="M5.7 0 1.4 10.985V55.88h15.284V64h8.597l8.12-8.12h12.418l16.716-16.716V0H5.7zm51.104 36.3L47.25 45.85H31.967l-8.12 8.12v-8.12H10.952V5.73h45.85V36.3zM47.25 15.716v16.716h-5.73V15.716h5.73zm-15.284 0v16.716h-5.73V15.716h5.73z"/>
      </g>
    </g>
  </g>
</svg>
