# Inkosmos

**A printed guide to the solar system.** A live, top-down map of the solar system, drawn like a risograph poster: navy ink, stipple shading and a handful of spot colours on textured paper.

**[Open Inkosmos →](https://devansh-shah-7.github.io/inkosmos/)**

![The solar system tonight, in compact scale](assets/overview.jpg)

## What's on the map

- **The Sun and the eight planets** in their real positions for today, worked out in your browser from orbital elements.
- **Dwarf planets**: Ceres, Pluto, Haumea, Makemake, Eris and Sedna.
- **Comets**: Halley, Encke, 67P/Churyumov–Gerasimenko, Swift–Tuttle, Hale–Bopp and the interstellar visitor 3I/ATLAS. Their tails grow as they near the Sun and always point away from it.
- **The asteroid belt, Jupiter's Trojans, the Kuiper belt, the heliopause and the Oort cloud**, each with its own close-up.
- **Voyager 1 and 2**, along their real flybys of the giant planets and out through the heliopause.

Click any world, region or label for a close-up with live numbers (distance, light time, speed) and a fact card. Drag to move, then pinch, scroll or use + and − to zoom, from Mercury out to the Oort cloud.

| Voyager 2's Grand Tour | The Kuiper belt |
| --- | --- |
| ![Voyager 2 close-up](assets/voyager2.jpg) | ![Kuiper belt close-up](assets/kuiper.jpg) |

## More

- **Time travel**: a date slider from 1900 to 2100, with playback from a day to ten years per second.
- **Two scales**: *compact*, which squeezes distances so everything fits, and *true scale*, which shows how empty space really is.
- **A positions table**, a distance ladder from Mercury to the nearest star, and a written chapter guide for anyone new to astronomy.
- **Works on phones.** Everything is a single HTML file, with no tracking and no server.

<img src="assets/phone.jpg" alt="Inkosmos on a phone" width="300">

## How it works

- **Planets** use JPL's approximate Keplerian elements (E. M. Standish), good to a fraction of a degree between 1800 and 2050.
- **Dwarf planets and comets** use osculating elements from the JPL Small-Body Database, propagated with Kepler's laws (and the hyperbolic solution for 3I/ATLAS). They drift from the truth the farther you travel from today.
- **The Voyagers** follow waypoints at their real flyby dates, then their measured direction and speed.
- **What's simplified:**
  - the dots in the belts and clouds show where such objects are, not catalogued ones
  - the heliosphere's shape is simplified
  - planets are drawn far larger than life

There is no build step for the page itself: `web/index.html` is the whole site. `tools/build-site.sh` wraps it into a standalone page for GitHub Pages.

```sh
sh tools/build-site.sh && open _site/index.html
```

## Roadmap

- [x] Website
- [ ] macOS app and desktop widget
- [ ] iPhone home-screen widget (via Scriptable)

## Credits

- Orbital data: NASA JPL (Solar System Dynamics).
- Fonts: [Federant](https://fonts.google.com/specimen/Federant), [Krona One](https://fonts.google.com/specimen/Krona+One), [DM Mono](https://fonts.google.com/specimen/DM+Mono) and [Newsreader](https://fonts.google.com/specimen/Newsreader), via Google Fonts (SIL Open Font License).

MIT licensed. See [LICENSE](LICENSE).
