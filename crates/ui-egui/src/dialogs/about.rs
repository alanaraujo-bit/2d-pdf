//! Help ▸ About: the framework's hosted About dialog over the app's info and the baked credits.

use craft::behavior::IconId;
use craft::ui::patterns::form_dialogs::{AboutImage, AboutInfo, AboutLink, AboutTab, HostedAbout};

use crate::Pdf2dApp;

/// The 2D Tecnologia mark, unmodified; the framework draws it through its SVG picture.
const MARK: &[u8] = include_bytes!("../../../../docs/brand/2d-tecnologia-mark.svg");
/// The 2D Tecnologia wordmark for a light theme.
const LOGO: &[u8] = include_bytes!("../../../../docs/brand/2d-tecnologia-logo.svg");
/// The 2D Tecnologia wordmark for a dark theme, which the light one would not read on.
const LOGO_WHITE: &[u8] = include_bytes!("../../../../docs/brand/2d-tecnologia-logo-white.svg");

/// What the About tab shows: 2D PDF's name, blurb and version, the 2D Tecnologia brand, and the community links.
fn info() -> AboutInfo {
    let info = AboutInfo::new(
        "2D PDF",
        tl!("The PDF reader and editor by 2D Tecnologia. Created by Alan Araujo."),
        pdf2d_engine::build_info::version(),
    )
    .mark(AboutImage::svg("2D Tecnologia", MARK))
    .part_of(AboutImage::svg("2D Tecnologia", LOGO).dark(LOGO_WHITE))
    .built_with("Rendering: hayro (bootstrap) · UI: egui · Icons: Lucide (ISC) · Fonts: Inter, JetBrains Mono, Dancing Script (OFL)");
    info.links(pdf2d_engine::links::LINKS.iter().enumerate().map(|(i, l)| {
        let label = if i == 0 { tl!("Talk to us") } else { tl!(l.label) };
        AboutLink::new(label.to_string(), l.url).icon(IconId::new(l.icon))
    }))
}

impl Pdf2dApp {
    /// Opens the About window on `tab` (Help ▸ About, `help.about`).
    pub(crate) fn open_about(&mut self, tab: AboutTab) {
        crate::dialogs::host::open(self, HostedAbout::new(info(), crate::credits_data::credits()).tab(tab));
    }

    /// Opens the link the user activated in the About window, the way the `help.*` link commands do.
    pub(crate) fn about_pass(&mut self, _ctx: &egui::Context) {
        let Some(url) = self.dialogs.get_mut::<HostedAbout>().and_then(HostedAbout::take_link) else {
            return;
        };
        self.open_url(&url);
    }
}

#[cfg(test)]
mod tests {
    #[test]
    fn about_community_links_keep_their_icons_and_destinations() {
        let info = super::info();
        assert_eq!(info.links.len(), pdf2d_engine::links::LINKS.len());
        for (shown, expected) in info.links.iter().zip(pdf2d_engine::links::LINKS) {
            assert_eq!(shown.url, expected.url);
            assert_eq!(shown.icon, Some(craft::behavior::IconId::new(expected.icon)));
        }
    }
}
