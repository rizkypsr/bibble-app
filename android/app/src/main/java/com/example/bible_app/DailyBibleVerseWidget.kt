package com.example.bible_app

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews

import es.antonborri.home_widget.HomeWidgetPlugin

/**
 * Implementation of App Widget functionality.
 */
class DailyBibleVerseWidget : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        // There may be multiple widgets active, so update all of them
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onEnabled(context: Context) {
        // Enter relevant functionality for when the first widget is created
    }

    override fun onDisabled(context: Context) {
        // Enter relevant functionality for when the last widget is disabled
    }
}
internal fun updateAppWidget(
    context: Context,
    appWidgetManager: AppWidgetManager,
    appWidgetId: Int
) {
    val widgetData = HomeWidgetPlugin.getData(context)
    val views = RemoteViews(context.packageName, R.layout.daily_bible_verse_widget).apply {

       val headline = "Verse of The Day"
       setTextViewText(R.id.headline, headline)

       val description = widgetData.getString("bible_reference", null)
        setTextViewText(R.id.bible_reference, description ?: "No description set")

        val title = widgetData.getString("bible_verse", null)
        setTextViewText(R.id.bible_verse, title ?: "No title set")
        // setTextColor(R.id.bible_verse, android.graphics.Color.RED)

        
        //   setTextColor(R.id.bible_reference, android.graphics.Color.RED)
    }

    appWidgetManager.updateAppWidget(appWidgetId, views)
}
