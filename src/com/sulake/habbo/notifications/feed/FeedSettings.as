package com.sulake.habbo.notifications.feed
{
   public class FeedSettings
   {
      
      public static const _SafeStr_10963:int = 0;
      
      public static const _SafeStr_10542:int = 1;
      
      public static const _SafeStr_11253:int = 2;
      
      public static const _SafeStr_11299:int = 3;
      
      public static const FEED_CATEGORY_ME:int = 0;
      
      public static const _SafeStr_11198:int = 1;
      
      public static const FEED_CATEGORY_HOTEL:int = 2;
      
      private var _SafeStr_10051:NotificationController;
      
      private var _visibleFeedCategories:Vector.<int>;
      
      public function FeedSettings(param1:NotificationController)
      {
         super();
         _visibleFeedCategories = new Vector.<int>();
         _visibleFeedCategories.push(1);
         _visibleFeedCategories.push(0);
         _visibleFeedCategories.push(2);
      }
      
      public function dispose() : void
      {
         _SafeStr_10051 = null;
         _visibleFeedCategories = null;
      }
      
      public function getVisibleFeedCategories() : Vector.<int>
      {
         return _visibleFeedCategories;
      }
      
      public function toggleVisibleFeedCategory(param1:int) : void
      {
         _SafeStr_10051.updateFeedCategoryFiltering();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_10051 = "_-n1R"
 * @identifier _SafeStr_10542 = "_-I2u"
 * @identifier _SafeStr_10963 = "_-M2K"
 * @identifier _SafeStr_11198 = "_-11u"
 * @identifier _SafeStr_11253 = "_-7T"
 * @identifier _SafeStr_11299 = "_-21E"
 */
