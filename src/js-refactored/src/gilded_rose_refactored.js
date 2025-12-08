// domain/item.js
class Item {
    constructor(name, sellIn, quality) {
        this.validate(name, sellIn, quality);
        this.name = name;
        this.sellIn = sellIn;
        this.quality = quality;
    }

    validate(name, sellIn, quality) {
        if (typeof name !== 'string' || name.trim() === '') {
            throw new Error('Item name must be a non-empty string');
        }

        if (!Number.isInteger(sellIn)) {
            throw new Error('sellIn must be an integer');
        }

        if (!Number.isInteger(quality)) {
            throw new Error('quality must be an integer');
        }

        if (quality < 0) {
            throw new Error('quality cannot be negative');
        }

        if (quality > 50 && name !== 'Sulfuras, Hand of Ragnaros') {
            throw new Error('quality cannot exceed 50 for non-legendary items');
        }
    }
}

// domain/quality.js
class Quality {
    static MIN = 0;
    static MAX = 50;
    static LEGENDARY = 80;

    static clamp(value, itemName) {
        if (itemName === 'Sulfuras, Hand of Ragnaros') {
            return Quality.LEGENDARY;
        }
        return Math.max(Quality.MIN, Math.min(Quality.MAX, value));
    }

    static isLegendary(itemName) {
        return itemName === 'Sulfuras, Hand of Ragnaros';
    }
}

// domain/strategies/update-strategy.js
class UpdateStrategy {
    update(item) {
        throw new Error('Method not implemented');
    }
}

// domain/strategies/normal-item-strategy.js
class NormalItemStrategy extends UpdateStrategy {
    update(item) {
        if (!Quality.isLegendary(item.name)) {
            item.sellIn -= 1;
            let degradation = item.sellIn < 0 ? 2 : 1;

            if (item.name.startsWith('Conjured')) {
                degradation *= 2;
            }

            item.quality = Quality.clamp(item.quality - degradation, item.name);
        }
        return item;
    }
}

// domain/strategies/aged-brie-strategy.js
class AgedBrieStrategy extends UpdateStrategy {
    update(item) {
        item.sellIn -= 1;
        let increase = item.sellIn < 0 ? 2 : 1;
        item.quality = Quality.clamp(item.quality + increase, item.name);
        return item;
    }
}

// domain/strategies/backstage-pass-strategy.js
class BackstagePassStrategy extends UpdateStrategy {
    update(item) {
        item.sellIn -= 1;

        if (item.sellIn < 0) {
            item.quality = 0;
        } else if (item.sellIn < 6) {
            item.quality = Quality.clamp(item.quality + 3, item.name);
        } else if (item.sellIn < 11) {
            item.quality = Quality.clamp(item.quality + 2, item.name);
        } else {
            item.quality = Quality.clamp(item.quality + 1, item.name);
        }

        return item;
    }
}

// domain/strategies/sulfuras-strategy.js
class SulfurasStrategy extends UpdateStrategy {
    update(item) {
        // Sulfuras never changes
        item.quality = Quality.LEGENDARY;
        return item;
    }
}

// domain/strategy-factory.js
class StrategyFactory {
    static create(itemName) {
        switch (true) {
            case itemName === 'Aged Brie':
                return new AgedBrieStrategy();
            case itemName === 'Sulfuras, Hand of Ragnaros':
                return new SulfurasStrategy();
            case itemName === 'Backstage passes to a TAFKAL80ETC concert':
                return new BackstagePassStrategy();
            case itemName.startsWith('Conjured'):
                return new NormalItemStrategy(); // Conjured uses normal strategy with multiplier
            default:
                return new NormalItemStrategy();
        }
    }
}

// domain/shop.js
class Shop {
    constructor(items = []) {
        this.items = items;
        this.strategies = new Map();
        this.initializeStrategies();
    }

    initializeStrategies() {
        this.items.forEach(item => {
            if (!this.strategies.has(item.name)) {
                this.strategies.set(item.name, StrategyFactory.create(item.name));
            }
        });
    }

    updateQuality() {
        return this.items.map(item => {
            const strategy = this.strategies.get(item.name) || StrategyFactory.create(item.name);
            this.strategies.set(item.name, strategy);
            return strategy.update({ ...item });
        });
    }

    addItem(item) {
        if (!(item instanceof Item)) {
            throw new Error('Only Item instances can be added to the shop');
        }
        this.items.push(item);
        if (!this.strategies.has(item.name)) {
            this.strategies.set(item.name, StrategyFactory.create(item.name));
        }
        return this;
    }

    removeItem(index) {
        if (index < 0 || index >= this.items.length) {
            throw new Error('Invalid item index');
        }
        this.items.splice(index, 1);
        return this;
    }

    getItemsByType(type) {
        const strategy = StrategyFactory.create(type);
        return this.items.filter(item => {
            const itemStrategy = StrategyFactory.create(item.name);
            return itemStrategy.constructor === strategy.constructor;
        });
    }
}

// index.js (main export)
module.exports = {
    Item,
    Shop,
    UpdateStrategy,
    NormalItemStrategy,
    AgedBrieStrategy,
    BackstagePassStrategy,
    SulfurasStrategy,
    StrategyFactory,
    Quality
};