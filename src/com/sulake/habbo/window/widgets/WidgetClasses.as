package com.sulake.habbo.window.widgets
{
   import flash.utils.Dictionary;
   
   public class WidgetClasses
   {
      
      private static var key:String;
      
      public static var _SafeStr_4661:Dictionary = new Dictionary();
      
      public static var WIDGET_TYPES:Array = [];
      
      _SafeStr_4661["avatar_image"] = AvatarImageWidget;
      _SafeStr_4661["badge_image"] = BadgeImageWidget;
      _SafeStr_4661["balloon"] = BalloonWidget;
      _SafeStr_4661["countdown"] = CountdownWidget;
      _SafeStr_4661["chest_overlay_grid"] = ChestItemGridOverlayWidget;
      _SafeStr_4661["hover_bitmap"] = HoverBitmapWidget;
      _SafeStr_4661["illumina_border"] = IlluminaBorderWidget;
      _SafeStr_4661["illumina_chat_bubble"] = IlluminaChatBubbleWidget;
      _SafeStr_4661["illumina_input"] = IlluminaInputWidget;
      _SafeStr_4661["progress_indicator"] = ProgressIndicatorWidget;
      _SafeStr_4661["limited_item_overlay_grid"] = LimitedItemGridOverlayWidget;
      _SafeStr_4661["limited_item_overlay_preview"] = LimitedItemPreviewOverlayWidget;
      _SafeStr_4661["limited_item_overlay_supply"] = LimitedItemSupplyLeftOverlayWidget;
      _SafeStr_4661["product_icon"] = ProductIconWidget;
      _SafeStr_4661["product_image"] = ProductImageWidget;
      _SafeStr_4661["rarity_item_overlay_grid"] = RarityItemGridOverlayWidget;
      _SafeStr_4661["rarity_item_overlay_preview"] = RarityItemPreviewOverlayWidget;
      _SafeStr_4661["separator"] = SeparatorWidget;
      _SafeStr_4661["updating_timestamp"] = UpdatingTimeStampWidget;
      _SafeStr_4661["running_number"] = RunningNumberWidget;
      _SafeStr_4661["pet_image"] = PetImageWidget;
      _SafeStr_4661["furniture_image"] = FurnitureImageWidget;
      _SafeStr_4661["room_previewer"] = RoomPreviewerWidget;
      _SafeStr_4661["pixel_limit"] = PixelLimitWidget;
      _SafeStr_4661["room_thumbnail"] = RoomThumbnailWidget;
      _SafeStr_4661["room_user_count"] = RoomUserCountWidget;
      for(key in _SafeStr_4661)
      {
         WIDGET_TYPES.push(key);
      }
      WIDGET_TYPES.sort();
      
      public function WidgetClasses()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4661 = "_-F2J"
 */
