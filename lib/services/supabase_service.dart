import '../main.dart';
import '../models/phone_model.dart';
import '../models/cart_item_model.dart';

class SupabaseService {
  
  Future<List<Phone>> getLatestPhones({int limit = 10}) async {
    try {
      final response = await supabase
          .from('phones')
          .select()
          .order('release_date', ascending: false)
          .limit(limit);

      return (response as List).map((json) => Phone.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch latest phones: $e');
    }
  }

  
  Future<List<Phone>> getAllPhones({String sortBy = 'latest'}) async {
    try {
      var query = supabase.from('phones').select();

      
      List<Map<String, dynamic>> response;

      switch (sortBy) {
        case 'latest':
          response = await query.order('release_date', ascending: false);
          break;
        case 'price_low':
          response = await query.order('price', ascending: true);
          break;
        case 'price_high':
          response = await query.order('price', ascending: false);
          break;
        case 'alphabetical':
          response = await query
              .order('brand', ascending: true)
              .order('model', ascending: true);
          break;
        default:
          response = await query;
      }

      return (response as List).map((json) => Phone.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch all phones: $e');
    }
  }

  
  Future<Phone> getPhoneById(String phoneId) async {
    try {
      final response =
          await supabase.from('phones').select().eq('id', phoneId).single();

      return Phone.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch phone details: $e');
    }
  }

  
  Future<List<CartItem>> getCartItems() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw Exception('User not logged in');

      final response = await supabase
          .from('cart_items')
          .select('*, phones(*)')
          .eq('user_id', userId);

      return (response as List).map((json) => CartItem.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch cart items: $e');
    }
  }

  
  Future<void> addToCart(String phoneId, {int quantity = 1}) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw Exception('User not logged in');

      
      final existing = await supabase
          .from('cart_items')
          .select()
          .eq('user_id', userId)
          .eq('phone_id', phoneId)
          .maybeSingle();

      if (existing != null) {
        
        await supabase
            .from('cart_items')
            .update({'quantity': existing['quantity'] + quantity}).eq(
                'id', existing['id']);
      } else {
      
        await supabase.from('cart_items').insert({
          'user_id': userId,
          'phone_id': phoneId,
          'quantity': quantity,
        });
      }
    } catch (e) {
      throw Exception('Failed to add to cart: $e');
    }
  }

  
  Future<void> updateCartItemQuantity(String cartItemId, int quantity) async {
    try {
      if (quantity <= 0) {
        await removeFromCart(cartItemId);
        return;
      }

      await supabase
          .from('cart_items')
          .update({'quantity': quantity}).eq('id', cartItemId);
    } catch (e) {
      throw Exception('Failed to update cart item: $e');
    }
  }

  
  Future<void> removeFromCart(String cartItemId) async {
    try {
      await supabase.from('cart_items').delete().eq('id', cartItemId);
    } catch (e) {
      throw Exception('Failed to remove from cart: $e');
    }
  }


  Future<void> clearCart() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw Exception('User not logged in');

      await supabase.from('cart_items').delete().eq('user_id', userId);
    } catch (e) {
      throw Exception('Failed to clear cart: $e');
    }
  }

  
  Future<int> getCartItemCount() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) return 0;

      final response =
          await supabase.from('cart_items').select().eq('user_id', userId);

      return (response as List).length;
    } catch (e) {
      return 0;
    }
  }
}
