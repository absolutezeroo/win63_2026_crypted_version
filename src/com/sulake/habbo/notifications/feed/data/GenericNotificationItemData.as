package com.sulake.habbo.notifications.feed.data
{
   import flash.display.BitmapData;
   
   public class GenericNotificationItemData
   {
      
      private var _SafeStr_5263:String;
      
      private var _SafeStr_7149:int;
      
      private var _description:String;
      
      private var _SafeStr_9593:BitmapData;
      
      private var _SafeStr_5528:BitmapData;
      
      private var _SafeStr_8652:String;
      
      private var _SafeStr_9203:String;
      
      public function GenericNotificationItemData()
      {
         super();
      }
      
      public function get title() : String
      {
         return _SafeStr_5263;
      }
      
      public function get timeStamp() : int
      {
         return _SafeStr_7149;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get decorationImage() : BitmapData
      {
         return _SafeStr_9593;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_5528;
      }
      
      public function get buttonAction() : String
      {
         return _SafeStr_8652;
      }
      
      public function get buttonCaption() : String
      {
         return _SafeStr_9203;
      }
      
      public function set title(param1:String) : void
      {
         _SafeStr_5263 = param1;
      }
      
      public function set timeStamp(param1:int) : void
      {
         _SafeStr_7149 = param1;
      }
      
      public function set description(param1:String) : void
      {
         _description = param1;
      }
      
      public function set decorationImage(param1:BitmapData) : void
      {
         _SafeStr_9593 = param1;
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_5528 = param1;
      }
      
      public function set buttonAction(param1:String) : void
      {
         _SafeStr_8652 = param1;
      }
      
      public function set buttonCaption(param1:String) : void
      {
         _SafeStr_9203 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_5528 = "_-a3"
 * @identifier _SafeStr_7149 = "_-s1b"
 * @identifier _SafeStr_8652 = "_-o5"
 * @identifier _SafeStr_9203 = "_-M1p"
 * @identifier _SafeStr_9593 = "_-I15"
 */
