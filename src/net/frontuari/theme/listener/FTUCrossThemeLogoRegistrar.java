package net.frontuari.theme.listener;

import org.adempiere.base.event.AbstractEventHandler;
import org.adempiere.base.event.IEventManager;
import org.adempiere.base.event.IEventTopics;
import org.osgi.service.event.Event;

/**
 * OSGi Declarative Services event handler that guarantees
 * {@link FTUCrossThemeLogoLifeCycle} is active on the running ZK
 * {@code WebApp} both at bundle activation/refresh and prior to desktop creation.
 */
public class FTUCrossThemeLogoRegistrar extends AbstractEventHandler {

	@Override
	protected void initialize() {
		registerEvent(IEventTopics.AFTER_LOGIN);
		FTUCrossThemeLogoLifeCycle.ensureRegisteredOnCurrentWebApp();
	}

	@Override
	protected void doHandleEvent(Event event) {
		FTUCrossThemeLogoLifeCycle.ensureRegisteredOnCurrentWebApp();
	}

	@Override
	public void unbindEventManager(IEventManager eventManager) {
		super.unbindEventManager(eventManager);
		FTUCrossThemeLogoLifeCycle.unregisterFromCurrentWebApp();
	}

}
