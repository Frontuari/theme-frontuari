package net.frontuari.theme.panel;

import java.io.IOException;
import java.util.logging.Level;

import org.adempiere.webui.ClientInfo;
import org.adempiere.webui.LayoutUtils;
import org.adempiere.webui.panel.HeaderPanel;
import org.adempiere.webui.theme.ThemeManager;
import org.compiere.util.CLogger;
import org.compiere.util.Env;
import org.zkoss.zk.ui.Component;
import org.zkoss.zk.ui.Executions;
import org.zkoss.zk.ui.HtmlBasedComponent;
import org.zkoss.zk.ui.Page;
import org.zkoss.zk.ui.util.Clients;
import org.zkoss.zul.Image;

/**
 * Custom desktop header panel for Frontuari Prime theme.
 * Supports multi-tenant web logos without aspect-ratio distortion,
 * coordinates Light / Dark theme logo switching, and ensures clean
 * layout restoration across desktop collapse/expand cycles and
 * two-row mobile responsive layouts.
 */
public class FTUHeaderPanel extends HeaderPanel {

	private static final long serialVersionUID = -3918472610583920417L;
	private static final CLogger log = CLogger.getCLogger(FTUHeaderPanel.class);

	private static final String DEFAULT_HEADER_LOGO_SUFFIX = "/theme/frontuari/images/header-logo.png";
	private static final String DARK_HEADER_LOGO_RESOURCE = "~./theme/frontuari/images/header-logo-dark.png";

	@Override
	protected void onCreate() {
		super.onCreate();
		if (getFellowIfAny("logo") instanceof Image logoImage) {
			try {
				org.zkoss.image.Image clientLogo = ThemeManager.getClientWebLogo();
				if (clientLogo != null) {
					logoImage.setContent(clientLogo);
					LayoutUtils.addSclass("ftu-client-header-logo", logoImage);
				} else {
					String smallLogo = ThemeManager.getSmallLogo();
					logoImage.setSrc(smallLogo);
					if (smallLogo != null && smallLogo.endsWith(DEFAULT_HEADER_LOGO_SUFFIX)
							&& Executions.getCurrent() != null) {
						LayoutUtils.addSclass("ftu-default-header-logo", logoImage);
						logoImage.setClientAttribute("data-ftu-light-src", Executions.encodeURL(smallLogo));
						logoImage.setClientAttribute("data-ftu-dark-src", Executions.encodeURL(DARK_HEADER_LOGO_RESOURCE));
						logoImage.invalidate();
					} else {
						LayoutUtils.addSclass("ftu-client-header-logo", logoImage);
					}
				}
				logoImage.setVisible(true);
			} catch (IOException e) {
				log.log(Level.WARNING, e.getLocalizedMessage(), e);
			}
		}

		Component themeToggle = getFellowIfAny("themeToggle");
		if (themeToggle instanceof HtmlBasedComponent toggleComp) {
			String adLanguage = Env.getAD_Language(Env.getCtx());
			boolean isSpanish = adLanguage != null && adLanguage.startsWith("es");
			toggleComp.setTooltiptext(isSpanish ? "Tema claro / oscuro" : "Light / dark theme");
		}

		if (ClientInfo.isMobile()) {
			requestDesktopLayoutResize();
		} else if (Executions.getCurrent() != null) {
			Clients.evalJavaScript("if(window.ftuTheme){window.ftuTheme.syncUI();}");
		}
	}

	@Override
	protected void onClientInfo() {
		super.onClientInfo();
		if (ClientInfo.isMobile()) {
			requestDesktopLayoutResize();
		}
	}

	@Override
	public void onPageAttached(Page newpage, Page oldpage) {
		super.onPageAttached(newpage, oldpage);
		if (newpage != null) {
			setHeight(null);
			setVflex(null);
			setWidth(null);
			setHflex(null);
			requestDesktopLayoutResize();
		}
	}

	private void requestDesktopLayoutResize() {
		if (Executions.getCurrent() == null) {
			return;
		}
		Clients.evalJavaScript(
			"if(window.ftuTheme){window.ftuTheme.syncUI();}"
			+ "setTimeout(function(){"
			+ "var el=document.querySelector('.desktop-layout');"
			+ "var w=el&&window.zk?zk.Widget.$(el):null;"
			+ "if(w&&typeof w.resize==='function'){w.resize();}"
			+ "},35);"
		);
	}

}
