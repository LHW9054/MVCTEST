package model;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.ArrayList;
import org.junit.jupiter.api.Test;

class CartTest {

    private Product product(int id, int price) {
        return new Product(1, id, 1, "商品" + id, "M", "pic", price);
    }

    @Test
    void 空のカートの合計は0円() {
        Cart cart = new Cart("user", new ArrayList<>());
        assertEquals("0円", cart.getTotalPriceString());
    }

    @Test
    void 商品を追加すると合計に加算される() {
        Cart cart = new Cart("user", new ArrayList<>());
        cart.add(product(1, 9800));
        cart.add(product(2, 2400));
        assertEquals("12,200円", cart.getTotalPriceString());
    }

    @Test
    void 指定した位置の商品だけ削除される() {
        Cart cart = new Cart("user", new ArrayList<>());
        cart.add(product(1, 9800));
        cart.add(product(2, 2400));
        cart.remove(0);
        assertEquals(1, cart.getListProd().size());
        assertEquals(2, cart.getListProd().get(0).getProductId());
    }
}
