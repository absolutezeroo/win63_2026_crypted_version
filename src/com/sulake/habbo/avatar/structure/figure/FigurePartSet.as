package com.sulake.habbo.avatar.structure.figure
{
   public class FigurePartSet implements _SafeCls_1839
   {
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_8008:int;
      
      private var _SafeStr_6776:Boolean;
      
      private var _SafeStr_8958:Boolean;
      
      private var _SafeStr_4939:Array;
      
      private var _hiddenLayers:Array;
      
      private var _SafeStr_9107:Boolean;
      
      private var _SafeStr_9484:Boolean;
      
      public function FigurePartSet(param1:XML, param2:String)
      {
         var _loc3_:FigurePart = null;
         var _loc5_:int = 0;
         super();
         _SafeStr_4778 = param2;
         _SafeStr_4872 = parseInt(param1.@id);
         _SafeStr_4645 = String(param1.@gender);
         _SafeStr_8008 = parseInt(param1.@club);
         _SafeStr_6776 = Boolean(parseInt(param1.@colorable));
         _SafeStr_8958 = Boolean(parseInt(param1.@selectable));
         _SafeStr_9107 = Boolean(parseInt(param1.@preselectable));
         _SafeStr_9484 = Boolean(parseInt(param1.@sellable));
         _SafeStr_4939 = [];
         _hiddenLayers = [];
         for each(var _loc4_ in param1.part)
         {
            _loc3_ = new FigurePart(_loc4_);
            _loc5_ = indexOfPartType(_loc3_);
            if(_loc5_ != -1)
            {
               _SafeStr_4939.splice(_loc5_,0,_loc3_);
            }
            else
            {
               _SafeStr_4939.push(_loc3_);
            }
         }
         for each(var _loc6_ in param1.hiddenlayers.layer)
         {
            _hiddenLayers.push(String(_loc6_.@parttype));
         }
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _SafeStr_4939)
         {
            _loc1_.dispose();
         }
         _SafeStr_4939 = null;
         _hiddenLayers = null;
      }
      
      private function indexOfPartType(param1:FigurePart) : int
      {
         var _loc3_:int = 0;
         var _loc2_:FigurePart = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_4939.length)
         {
            _loc2_ = _SafeStr_4939[_loc3_];
            if(_loc2_.type == param1.type && _loc2_.index < param1.index)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function getPart(param1:String, param2:int) : _SafeCls_2950
      {
         for each(var _loc3_ in _SafeStr_4939)
         {
            if(_loc3_.type == param1 && _loc3_.id == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get isColorable() : Boolean
      {
         return _SafeStr_6776;
      }
      
      public function get isSelectable() : Boolean
      {
         return _SafeStr_8958;
      }
      
      public function get parts() : Array
      {
         return _SafeStr_4939;
      }
      
      public function get hiddenLayers() : Array
      {
         return _hiddenLayers;
      }
      
      public function get isPreSelectable() : Boolean
      {
         return _SafeStr_9107;
      }
      
      public function get isSellable() : Boolean
      {
         return _SafeStr_9484;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1839 = "_-Y2Y"
 * @identifier _SafeCls_2950 = "_-x1X"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4939 = "_-G1r"
 * @identifier _SafeStr_6776 = "_-N2m"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8958 = "_-51h"
 * @identifier _SafeStr_9107 = "_-P26"
 * @identifier _SafeStr_9484 = "_-Ot"
 */
