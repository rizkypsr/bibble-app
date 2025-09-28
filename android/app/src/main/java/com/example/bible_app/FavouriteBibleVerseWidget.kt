package com.example.bible_app

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews

import es.antonborri.home_widget.HomeWidgetPlugin

/**
 * Implementation of App Widget functionality.
 */
class FavouriteBibleVerseWidget : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        // There may be multiple widgets active, so update all of them
        for (appWidgetId in appWidgetIds) {
            _updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onEnabled(context: Context) {
        // Enter relevant functionality for when the first widget is created
    }

    override fun onDisabled(context: Context) {
        // Enter relevant functionality for when the last widget is disabled
    }
}

internal fun _updateAppWidget(
    context: Context,
    appWidgetManager: AppWidgetManager,
    appWidgetId: Int
) {
    val widgetData = HomeWidgetPlugin.getData(context)
    val views = RemoteViews(context.packageName, R.layout.favourite_bible_verse_widget).apply {

       val headline = "Favourite Verse"
       setTextViewText(R.id.favourite_headline, headline)

       val description = widgetData.getString("favourite_bible_reference", null)
        setTextViewText(R.id.favourite_bible_reference, description ?: "No favourite verse yet.")

        val title = widgetData.getString("favourite_bible_verse", null)
        setTextViewText(R.id.favourite_bible_verse, title ?: "No favourite verse yet.")
        // setTextColor(R.id.bible_verse, android.graphics.Color.RED)

        
        //   setTextColor(R.id.bible_reference, android.graphics.Color.RED)
    }
    // Instruct the widget manager to update the widget
    appWidgetManager.updateAppWidget(appWidgetId, views)
}