import { router } from '@kit.ArkUI';
import { CommonConstants } from '../common/CommonConstants';

export class DataSource {
  static readonly DISH_CATEGORY_LIST: string[] = ['主食', '小食', '饮料'];
  static readonly DISH_NAME_LIST: string[][] = [['汉堡', '薯条'], ['鸡块', '洋葱圈'], ['可乐', '雪碧']];
  static readonly DISH_TAG_LIST: string[][] = [['热销', '新品'], ['热销', '辣'], ['冰', '大杯']];
  static readonly DISH_DESCRIPTION_LIST: string[][] =
    [['经典牛肉汉堡', '香脆薯条'], ['香脆鸡块', '金黄洋葱圈'], ['经典可乐', '清爽雪碧']];
  static readonly DISH_PRICE_LIST: string[][] = [['20', '12'], ['18', '15'], ['6', '6']];
  static readonly DISH_ORIGINAL_PRICE_LIST: string[][] = [['25', '15'], ['20', '18'], ['8', '8']];
  static readonly DISH_IMAGE_LIST: Resource[][] =
    [[$r('app.media.img_goods_logo_1')], [$r('app.media.img_goods_logo_1'),
      $r('app.media.img_goods_logo_1')], [$r('app.media.img_goods_logo_1'), $r('app.media.img_goods_logo_1')],
      [$r('app.media.img_goods_logo_1'), $r('app.media.img_goods_logo_1')]];
  private _dish_menu_table: DataSourceStyleAStyleA[] = [];

  public get dish_menu_table(): DataSourceStyleAStyleA[] {
    return this._dish_menu_table;
  }

  constructor() {
    DataSource.DISH_CATEGORY_LIST.forEach((cat_item, index_cat) => {
      let menu_list: DataSourceStyleBStyleB[] = [];
      DataSource.DISH_NAME_LIST[index_cat].forEach((item, index) => {
        menu_list.push(new DataSourceStyleBStyleB(item,
          DataSource.DISH_TAG_LIST[index_cat][index],
          DataSource.DISH_DESCRIPTION_LIST[index_cat][index], DataSource.DISH_PRICE_LIST[index_cat][index],
          DataSource.DISH_ORIGINAL_PRICE_LIST[index_cat][index], $r('app.media.img_goods_logo_1')))
      })
      this._dish_menu_table.push(new DataSourceStyleAStyleA(cat_item, menu_list));
    })
  }
}

export class DataSourceStyleAStyleA {
  private title: string;
  private items: DataSourceStyleBStyleB[];

  constructor(title: string, items: DataSourceStyleBStyleB[]) {
    this.title = title;
    this.items = items;
  }

  getTitle(): string {
    return this.title;
  }

  getItems(): DataSourceStyleBStyleB[] {
    return this.items;
  }
}

export class DataSourceStyleBStyleB {
  private dishName: string;
  private dishTag: string;
  private dishProfile: string;
  private dishPrice: string;
  private dishOriginalPrice: string;
  private dishImage: Resource;

  constructor(dishName: string, dishTag: string, dishProfile: string, dishPrice: string, dishOriginalPrice: string,
    dishImage: Resource) {
    this.dishName = dishName;
    this.dishTag = dishTag;
    this.dishProfile = dishProfile;
    this.dishPrice = dishPrice;
    this.dishOriginalPrice = dishOriginalPrice;
    this.dishImage = dishImage;
  }

  getDishName(): string {
    return this.dishName;
  }

  getDishTag(): string {
    return this.dishTag;
  }

  getDishProfile(): string {
    return this.dishProfile;
  }

  getDishPrice(): string {
    return this.dishPrice;
  }

  getDishOriginalPrice(): string {
    return this.dishOriginalPrice;
  }

  getDishImage(): Resource {
    return this.dishImage;
  }
}
