package com.sulake.habbo.catalog.collectibles.tabs.subviews
{
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.collectibles._SafeCls_2382;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.window.widgets._SafeCls_3710;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.display.BitmapData;
   
   public class CollectibleProductPreviewer implements _SafeCls_2382
   {
      
      private var _SafeStr_6491:Number;
      
      private var _SafeStr_6520:_SafeCls_2270;
      
      private var _SafeStr_6841:_SafeCls_2270;
      
      private var _SafeStr_6509:_SafeCls_2270;
      
      private var _SafeStr_5792:_SafeCls_2133;
      
      private var _SafeStr_7034:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5597:EffectPreviewer;
      
      private var _SafeStr_7344:IStaticBitmapWrapperWindow;
      
      private var _disposed:Boolean;
      
      public function CollectibleProductPreviewer(param1:_SafeCls_2133, param2:_SafeCls_2270, param3:_SafeCls_2270, param4:IStaticBitmapWrapperWindow, param5:_SafeCls_2270 = null, param6:IStaticBitmapWrapperWindow = null, param7:_SafeCls_2270 = null, param8:_SafeCls_581 = null)
      {
         super();
         _SafeStr_6520 = param5;
         _SafeStr_6841 = param2;
         _SafeStr_6509 = param3;
         _SafeStr_5792 = param1;
         _SafeStr_7034 = param6;
         if(param7 != null && param8 != null)
         {
            _SafeStr_5597 = new EffectPreviewer(param7,param8);
         }
         _SafeStr_7344 = param4;
         clearPreviewer();
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_6491 = -1;
         if(_SafeStr_6520 != null)
         {
            _SafeStr_6520.visible = false;
         }
         if(_SafeStr_5792 != null)
         {
            _SafeStr_5792.visible = false;
         }
         if(_SafeStr_6841 != null)
         {
            _SafeStr_6841.visible = false;
         }
         if(_SafeStr_7034 != null)
         {
            _SafeStr_7034.visible = false;
         }
         if(_SafeStr_6509 != null)
         {
            _SafeStr_6509.visible = false;
         }
         if(_SafeStr_5597 != null)
         {
            _SafeStr_5597.visible = false;
         }
         if(_SafeStr_7344 != null)
         {
            _SafeStr_7344.visible = false;
         }
      }
      
      public function set imageResult(param1:_SafeCls_2163) : void
      {
         clearPreviewer();
         if(!_SafeStr_5792)
         {
            return;
         }
         if(param1 != null)
         {
            _SafeStr_6491 = param1.id;
            setPreviewImage(param1.data);
         }
      }
      
      public function set avatarResult(param1:String) : void
      {
         clearPreviewer();
         if(!_SafeStr_6520)
         {
            return;
         }
         _SafeStr_6520.visible = true;
         var _loc2_:_SafeCls_2592 = _SafeStr_6520.widget as _SafeCls_2592;
         _loc2_.figure = param1;
      }
      
      public function set badgeResult(param1:String) : void
      {
         clearPreviewer();
         if(!_SafeStr_6841)
         {
            return;
         }
         _SafeStr_6841.visible = true;
         var _loc2_:_SafeCls_2654 = _SafeStr_6841.widget as _SafeCls_2654;
         _loc2_.badgeId = param1;
      }
      
      public function set petResult(param1:String) : void
      {
         clearPreviewer();
         if(!_SafeStr_6509)
         {
            return;
         }
         _SafeStr_6509.visible = true;
         var _loc2_:_SafeCls_3710 = _SafeStr_6509.widget as _SafeCls_3710;
         _loc2_.figure = param1;
      }
      
      public function setEffectResult(param1:String, param2:int) : void
      {
         clearPreviewer();
         if(!_SafeStr_5597)
         {
            return;
         }
         _SafeStr_5597.visible = true;
         _SafeStr_5597.update(param1,param2);
      }
      
      public function setUnknownImage() : void
      {
         clearPreviewer();
         if(!_SafeStr_7344)
         {
            return;
         }
         _SafeStr_7344.visible = true;
      }
      
      public function setPlaceholder() : void
      {
         clearPreviewer();
         if(!_SafeStr_7034)
         {
            return;
         }
         _SafeStr_7034.visible = true;
      }
      
      private function setPreviewImage(param1:BitmapData) : void
      {
         if(_SafeStr_5792 == null)
         {
            return;
         }
         if(param1 == null)
         {
            _SafeStr_5792.visible = false;
            return;
         }
         _SafeStr_5792.bitmap = param1.clone();
         _SafeStr_5792.visible = true;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_6491 == param1 && _SafeStr_5792 != null)
         {
            setPreviewImage(param2);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5597 != null)
         {
            _SafeStr_5597.dispose();
            _SafeStr_5597 = null;
         }
         _SafeStr_6491 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2382 = "_-7e"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3710 = "_-M17"
 * @identifier _SafeStr_5597 = "_-O2c"
 * @identifier _SafeStr_5792 = "_-H14"
 * @identifier _SafeStr_6491 = "_-T2v"
 * @identifier _SafeStr_6509 = "_-V1T"
 * @identifier _SafeStr_6520 = "_-c10"
 * @identifier _SafeStr_6841 = "_-S14"
 * @identifier _SafeStr_7034 = "_-H1S"
 * @identifier _SafeStr_7344 = "_-U1w"
 */
