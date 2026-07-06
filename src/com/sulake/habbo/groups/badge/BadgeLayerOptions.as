package com.sulake.habbo.groups.badge
{
   public class BadgeLayerOptions
   {
      
      private var _SafeStr_6721:int = -1;
      
      private var _SafeStr_7780:int = -1;
      
      private var _SafeStr_7400:int = -1;
      
      private var _SafeStr_5928:int = -1;
      
      private var _SafeStr_6086:int = -1;
      
      public function BadgeLayerOptions()
      {
         super();
      }
      
      public function setGrid(param1:int) : void
      {
         _SafeStr_5928 = Math.floor(param1 % 3);
         _SafeStr_6086 = Math.floor(param1 / 3);
      }
      
      public function clone() : BadgeLayerOptions
      {
         var _loc1_:BadgeLayerOptions = new BadgeLayerOptions();
         _loc1_._SafeStr_6721 = _SafeStr_6721;
         _loc1_._SafeStr_7780 = _SafeStr_7780;
         _loc1_._SafeStr_7400 = _SafeStr_7400;
         _loc1_._SafeStr_5928 = _SafeStr_5928;
         _loc1_._SafeStr_6086 = _SafeStr_6086;
         return _loc1_;
      }
      
      public function equalVisuals(param1:BadgeLayerOptions) : Boolean
      {
         if(param1 == null || _SafeStr_5928 != param1.gridX || _SafeStr_6086 != param1.gridY || _SafeStr_7400 != param1.colorIndex)
         {
            return false;
         }
         if(_SafeStr_6721 == 0 && param1.layerIndex != 0 || _SafeStr_6721 != 0 && param1.layerIndex == 0)
         {
            return false;
         }
         return true;
      }
      
      public function isGridEqual(param1:BadgeLayerOptions) : Boolean
      {
         if(param1.gridX == _SafeStr_5928 && param1.gridY == _SafeStr_6086)
         {
            return true;
         }
         return false;
      }
      
      public function get layerIndex() : int
      {
         return _SafeStr_6721;
      }
      
      public function set layerIndex(param1:int) : void
      {
         _SafeStr_6721 = param1;
      }
      
      public function get partIndex() : int
      {
         return _SafeStr_7780;
      }
      
      public function set partIndex(param1:int) : void
      {
         _SafeStr_7780 = param1;
      }
      
      public function get colorIndex() : int
      {
         return _SafeStr_7400;
      }
      
      public function set colorIndex(param1:int) : void
      {
         _SafeStr_7400 = param1;
      }
      
      public function get gridX() : int
      {
         return _SafeStr_5928;
      }
      
      public function set gridX(param1:int) : void
      {
         _SafeStr_5928 = param1;
      }
      
      public function get gridY() : int
      {
         return _SafeStr_6086;
      }
      
      public function set gridY(param1:int) : void
      {
         _SafeStr_6086 = param1;
      }
      
      public function get position() : int
      {
         return gridY * 3 + gridX;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5928 = "_-S2B"
 * @identifier _SafeStr_6086 = "_-X16"
 * @identifier _SafeStr_6721 = "_-JQ"
 * @identifier _SafeStr_7400 = "_-J1A"
 * @identifier _SafeStr_7780 = "_-N1Z"
 */
