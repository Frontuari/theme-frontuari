package net.frontuari.theme.listener;

import java.io.IOException;
import java.util.logging.Level;

import net.frontuari.theme.panel.FTUHeaderPanel;

import org.adempiere.webui.ClientInfo;
import org.adempiere.webui.panel.HeaderPanel;
import org.adempiere.webui.theme.ITheme;
import org.adempiere.webui.theme.ThemeManager;
import org.compiere.util.CLogger;
import org.zkoss.zhtml.impl.AbstractTag;
import org.zkoss.zk.ui.Component;
import org.zkoss.zk.ui.Desktop;
import org.zkoss.zk.ui.HtmlBasedComponent;
import org.zkoss.zk.ui.Page;
import org.zkoss.zk.ui.ShadowElement;
import org.zkoss.zk.ui.WebApp;
import org.zkoss.zk.ui.WebApps;
import org.zkoss.zk.ui.event.Events;
import org.zkoss.zk.ui.util.Configuration;
import org.zkoss.zk.ui.util.UiLifeCycle;
import org.zkoss.zul.Image;

/**
 * Cross-theme ZK UI lifecycle listener that brings {@link FTUHeaderPanel}'s
 * multi-tenant company web logo support ({@code AD_ClientInfo.LogoWeb_ID})
 * and proportional logo sizing to standard iDempiere themes
 * ({@code default}, {@code iceblue_c}, etc.) whenever this plugin is installed.
 */
public class FTUCrossThemeLogoLifeCycle implements UiLifeCycle {

	private static final CLogger log = CLogger.getCLogger(FTUCrossThemeLogoLifeCycle.class);

	private static final String FTU_THEME_NAME = "frontuari";
	private static final String ABOUT_MAIN_PANEL_LOGO_SCLASS = "about-main-panel-logo";

	private static final String ATTR_CONFIG_REGISTERED = "net.frontuari.theme.crossThemeLogoRegistered";
	private static final String ATTR_HEADER_HOOKED = "net.frontuari.theme.headerHooked";
	private static final String ATTR_HEADER_LOGO_APPLIED = "net.frontuari.theme.headerLogoApplied";
	private static final String ATTR_LARGE_LOGO_APPLIED = "net.frontuari.theme.largeLogoApplied";

	private static final String DESKTOP_HEADER_LOGO_STYLE =
		"cursor: pointer; display: inline-block; max-height: 34px; max-width: 170px; "
		+ "width: auto; height: auto; object-fit: contain; vertical-align: middle; margin: 0 6px 0 2px;";

	private static final String MOBILE_HEADER_LOGO_STYLE =
		"cursor: pointer; display: inline-block; max-height: 26px; max-width: 125px; "
		+ "width: auto; height: auto; object-fit: contain; vertical-align: middle;";

	private static final String LARGE_LOGO_STYLE =
		"max-height: 105px; max-width: 250px; width: auto; height: auto; "
		+ "object-fit: contain; vertical-align: middle;";

	/**
	 * Ensure a single {@link FTUCrossThemeLogoLifeCycle} listener is registered
	 * on the active ZK {@link WebApp} configuration.
	 */
	public static void ensureRegisteredOnCurrentWebApp() {
		WebApp webApp = WebApps.getCurrent();
		if (webApp != null) {
			ensureRegistered(webApp.getConfiguration());
		}
	}

	/**
	 * Ensure a single {@link FTUCrossThemeLogoLifeCycle} listener is registered
	 * on the provided ZK {@link Configuration}.
	 *
	 * @param config ZK web application configuration
	 */
	public static synchronized void ensureRegistered(Configuration config) {
		if (config == null || Boolean.TRUE.equals(config.getAttribute(ATTR_CONFIG_REGISTERED))) {
			return;
		}
		try {
			config.removeListener(FTUCrossThemeLogoLifeCycle.class);
			config.addListener(FTUCrossThemeLogoLifeCycle.class);
			config.setAttribute(ATTR_CONFIG_REGISTERED, Boolean.TRUE);
		} catch (Exception e) {
			log.log(Level.WARNING, e.getLocalizedMessage(), e);
		}
	}

	/**
	 * Unregister {@link FTUCrossThemeLogoLifeCycle} from the active ZK {@link WebApp}.
	 */
	public static synchronized void unregisterFromCurrentWebApp() {
		WebApp webApp = WebApps.getCurrent();
		if (webApp != null && webApp.getConfiguration() != null) {
			Configuration config = webApp.getConfiguration();
			config.removeListener(FTUCrossThemeLogoLifeCycle.class);
			config.removeAttribute(ATTR_CONFIG_REGISTERED);
		}
	}

	@Override
	public void afterComponentAttached(Component comp, Page page) {
		if (comp instanceof HeaderPanel headerPanel && !(comp instanceof FTUHeaderPanel)) {
			hookHeaderPanel(headerPanel);
		} else if (comp instanceof Image image && isNonFrontuariLargeLogo(image)) {
			applyLargeLogoSizing(image);
		}
	}

	private void hookHeaderPanel(HeaderPanel headerPanel) {
		if (!Boolean.TRUE.equals(headerPanel.getAttribute(ATTR_HEADER_HOOKED))) {
			headerPanel.setAttribute(ATTR_HEADER_HOOKED, Boolean.TRUE);
			headerPanel.addEventListener(Events.ON_CREATE, event -> applyCrossThemeHeaderLogo(headerPanel));
		}
		if (headerPanel.getLogo() != null) {
			applyCrossThemeHeaderLogo(headerPanel);
		}
	}

	private void applyCrossThemeHeaderLogo(HeaderPanel headerPanel) {
		Image logoImage = headerPanel.getLogo();
		if (logoImage == null && headerPanel.getFellowIfAny("logo") instanceof Image fellowLogo) {
			logoImage = fellowLogo;
		}
		if (logoImage == null) {
			return;
		}
		if (!Boolean.TRUE.equals(logoImage.getAttribute(ATTR_HEADER_LOGO_APPLIED))) {
			logoImage.setAttribute(ATTR_HEADER_LOGO_APPLIED, Boolean.TRUE);
			try {
				org.zkoss.image.Image clientLogo = ThemeManager.getClientWebLogo();
				if (clientLogo != null) {
					logoImage.setContent(clientLogo);
				} else {
					logoImage.setSrc(ThemeManager.getSmallLogo());
				}
				logoImage.setVisible(true);
			} catch (IOException e) {
				log.log(Level.WARNING, e.getLocalizedMessage(), e);
			}
		}
		logoImage.setStyle(ClientInfo.isMobile() ? MOBILE_HEADER_LOGO_STYLE : DESKTOP_HEADER_LOGO_STYLE);
	}

	private boolean isNonFrontuariLargeLogo(Image image) {
		Component parent = image.getParent();
		if (parent == null || FTU_THEME_NAME.equals(ThemeManager.getTheme())) {
			return false;
		}
		if (parent instanceof AbstractTag tag) {
			return hasSclassToken(tag.getSclass(), ITheme.LOGIN_BOX_HEADER_LOGO_CLASS);
		}
		if (parent instanceof HtmlBasedComponent htmlParent) {
			return hasSclassToken(htmlParent.getSclass(), ABOUT_MAIN_PANEL_LOGO_SCLASS);
		}
		return false;
	}

	private void applyLargeLogoSizing(Image image) {
		if (Boolean.TRUE.equals(image.getAttribute(ATTR_LARGE_LOGO_APPLIED))) {
			return;
		}
		image.setAttribute(ATTR_LARGE_LOGO_APPLIED, Boolean.TRUE);
		String existingStyle = image.getStyle();
		if (existingStyle == null || existingStyle.isBlank()) {
			image.setStyle(LARGE_LOGO_STYLE);
		} else {
			image.setStyle(existingStyle + "; " + LARGE_LOGO_STYLE);
		}
	}

	private static boolean hasSclassToken(String sclass, String token) {
		if (sclass == null || sclass.isEmpty() || token == null || token.isEmpty()) {
			return false;
		}
		if (sclass.equals(token)) {
			return true;
		}
		for (String part : sclass.split("\\s+")) {
			if (token.equals(part)) {
				return true;
			}
		}
		return false;
	}

	@Override
	public void afterComponentDetached(Component comp, Page page) {
	}

	@Override
	public void afterComponentMoved(Component parent, Component child, Component prevparent) {
	}

	@Override
	public void afterPageAttached(Page page, Desktop desktop) {
	}

	@Override
	public void afterPageDetached(Page page, Desktop prevdesktop) {
	}

	@Override
	public void afterShadowAttached(ShadowElement shadow, Component host) {
	}

	@Override
	public void afterShadowDetached(ShadowElement shadow, Component prevhost) {
	}

}
