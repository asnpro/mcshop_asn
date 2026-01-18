export interface DataSourceStyleAStyleA {
  image: Resource;
  tagName?: string;
  name?: string;
  desc?: string;
  buttonName?: string;
}

export enum DataSource { Loading = 0, End = 1}

export class Data implements IDataSource {
  private dataArray: DataSourceStyleAStyleA[] = [];
  private listeners: DataChangeListener[] = [];
  private tagNames: string[] = ['热销推荐', '人气爆款', '超值精选', '新品上市'];
  private names: string[] = ['经典汉堡套餐', '香辣鸡腿堡套餐', '双层芝士汉堡', '奥尔良烤鸡腿堡'];
  private pureImg: Resource[] =
    [$r('app.media.recommend2'), $r('app.media.recommend3'), $r('app.media.recommend4'), $r('app.media.recommend5')];

  constructor() {
    this.dataArray.push({ image: this.pureImg[0] })
    for (let i = 1; i < 4; i++) {
      let len = this.pureImg.length;
      if (this.tagNames.length < len) {
        len = this.tagNames.length
      }
      if (this.names.length < len) {
        len = this.names.length
      }
      this.dataArray.push({
        image: this.pureImg[i % len],
        tagName: this.tagNames[i % len],
        name: this.names[i % len],
        desc: '多种款式可选',
        buttonName: '立即下单'
      });
    }
  } // 获取索引对应的数据

  public getData(index: number): DataSourceStyleAStyleA {
    return this.dataArray[index];
  }

  // 通知控制器数据重新加载
  notifyDataReload(): void {
    this.listeners.forEach(listener => {
      listener.onDataReloaded();
    })
  } // 通知控制器数据增加

  notifyDataAdd(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataAdd(index);
    })
  }

  // 通知控制器数据变化
  notifyDataChange(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataChange(index);
    })
  }

  // 通知控制器数据删除
  notifyDataDelete(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataDelete(index);
    })
  }

  // 通知控制器数据位置变化
  notifyDataMove(from: number, to: number): void {
    this.listeners.forEach(listener => {
      listener.onDataMove(from, to);
    })
  }

  //通知控制器数据批量修改
  notifyDatasetChange(operations: DataOperation[]): void {
    this.listeners.forEach(listener => {
      listener.onDatasetChange(operations);
    })
  }

  // 获取数据总数
  public totalCount(): number {
    return this.dataArray.length;
  }

  // 注册改变数据的控制器
  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener);
    }
  }

  // 注销改变数据的控制器
  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener);
    if (pos >= 0) {
      this.listeners.splice(pos, 1);
    }
  }

  // 增加数据
  public add1stItem(): void {
    let i = this.dataArray.length;
    this.dataArray.splice(0, 0, {
      image: $r(`app.media.ShopGoods${i % 5 + 4}`),
      tagName: this.tagNames[i % 3],
      name: this.names[i % 3],
      desc: '多款披萨可选',
      buttonName: '立即下单'
    });
    this.notifyDataAdd(0);
  }

  // 在数据尾部增加一个元素
  public addLastItem(): void {
    let i = this.dataArray.length;
    this.dataArray.splice(this.dataArray.length, 0, {
      image: $r(`app.media.ShopGoods${i % 5 + 4}`),
      tagName: this.tagNames[i % 3],
      name: this.names[i % 3],
      desc: '多款披萨可选',
      buttonName: '立即下单'
    });
    this.notifyDataAdd(this.dataArray.length - 1);
  }

  // 在指定索引位置增加一个元素
  public addItem(index: number): void {
    let i = this.dataArray.length;
    this.dataArray.splice(index, 0, {
      image: $r(`app.media.ShopGoods${i % 5 + 4}`),
      tagName: this.tagNames[i % 3],
      name: this.names[i % 3],
      desc: '多款披萨可选',
      buttonName: '立即下单'
    });
    this.notifyDataAdd(index);
  }

  // 删除第一个元素
  public delete1stItem(): void {
    this.dataArray.splice(0, 1);
    this.notifyDataDelete(0);
  }

  // 删除第二个元素
  public delete2ndItem(): void {
    this.dataArray.splice(1, 1);
    this.notifyDataDelete(1);
  }

  // 删除最后一个元素
  public deleteLastItem(): void {
    this.dataArray.splice(-1, 1);
    this.notifyDataDelete(this.dataArray.length);
  }

  // 在指定索引位置删除一个元素
  public deleteItem(index: number): void {
    this.dataArray.splice(index, 1);
    this.notifyDataDelete(index);
  }

  // 重新加载数据
  public reload(): void {
    this.dataArray.splice(1, 1);
    this.dataArray.splice(3, 2);
    this.notifyDataReload();
  }
}
