//
//  SamplePrayer.swift
//  PrayerApp
//
//  A model for pre-written sample prayers that users can browse and copy
//

import Foundation

struct SamplePrayer: Identifiable, Codable {
    let id: UUID
    let title: String
    let details: String
    let category: String
    let source: String // e.g., "The Valley of Vision", "Traditional", etc.

    init(id: UUID = UUID(), title: String, details: String, category: String, source: String) {
        self.id = id
        self.title = title
        self.details = details
        self.category = category
        self.source = source
    }
}

// Sample Prayers Collection
struct SamplePrayers {
    static let all: [SamplePrayer] = [
        // Prayers from The Valley of Vision (Puritan Prayers)
        SamplePrayer(
            title: "The Valley of Vision",
            details: """
Lord, high and holy, meek and lowly,
Thou hast brought me to the valley of vision,
where I live in the depths but see thee in the heights;
hemmed in by mountains of sin I behold thy glory.

Let me learn by paradox
that the way down is the way up,
that to be low is to be high,
that the broken heart is the healed heart,
that the contrite spirit is the rejoicing spirit,
that the repenting soul is the victorious soul,
that to have nothing is to possess all,
that to bear the cross is to wear the crown,
that to give is to receive,
that the valley is the place of vision.

Lord, in the daytime stars can be seen from deepest wells,
and the deeper the wells the brighter thy stars shine;
Let me find thy light in my darkness,
thy life in my death,
thy joy in my sorrow,
thy grace in my sin,
thy riches in my poverty,
thy glory in my valley.
""",
            category: "General",
            source: "The Valley of Vision"
        ),

        SamplePrayer(
            title: "A Morning Prayer",
            details: """
O God of the morning, at whose voice the sun arises,
Awaken my soul to fresh desire and holy purpose.
Let not the shadows of last night
darken the freshness of this new day.

As morning light scatters the darkness,
so may Your truth scatter my doubts,
Your love cast out my fears,
and Your strength sustain my weakness.

Make this day bright with Your presence,
fruitful by Your grace,
and peaceful in Your love.
Through Jesus Christ our Lord.
""",
            category: "General",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "The Blessed Life",
            details: """
O God,
I bless thee for the means of grace:
for secret prayer, thy house, thy day, thy Word, thy sacraments.

Help me to profit by each means,
that I may grow in grace,
live by faith more firmly,
walk with thee more closely,
may my every venture be with thee,
my every moment thy service.
""",
            category: "Thanksgiving",
            source: "The Valley of Vision"
        ),

        SamplePrayer(
            title: "Regeneration",
            details: """
O God, the author of all good,
I come to thee for the grace another day will require for its duties and events.
I step out into a wicked world; I carry about with me an evil heart.

I know that without thee I can do nothing,
that everything with which I shall be concerned,
however harmless in itself,
may prove an occasion of sin or folly,
unless I am kept by thy power.

Hold thou me up, and I shall be safe.
Preserve my understanding from subtlety of error,
my affections from love of idols,
my character from stain of vice,
my profession from every form of evil.
""",
            category: "Guidance",
            source: "The Valley of Vision"
        ),

        SamplePrayer(
            title: "For Family",
            details: """
Heavenly Father,
I pray for my family today.
Unite us in love and mutual care,
Help us to bear one another's burdens,
to forgive as we have been forgiven,
and to serve one another in humility.

May our home be a place of grace,
where kind words are spoken,
where patience is practiced,
where love abounds.

Protect us from harm,
provide for our needs,
and draw each heart closer to You.
""",
            category: "Family",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "The Christian's Daily Resolve",
            details: """
Lord,
In thy strength I go forth into this day,
with a sincere desire to please thee in all things.

Whatever duty thou shalt assign me,
whatever cross thou shalt allot me,
I take both with contentment and delight.

Make me faithful in small things,
that I may have the larger trust.
Help me to see thee in every circumstance,
and in all things to live to thy glory.
""",
            category: "Guidance",
            source: "The Valley of Vision"
        ),

        SamplePrayer(
            title: "For Work and Ministry",
            details: """
O Lord my God,
As I go about my work today,
help me to remember that I serve You in all I do.

Grant me diligence without anxiety,
excellence without pride,
and faithfulness in both great and small tasks.

When challenges arise, give me wisdom;
when success comes, give me humility;
in all things, may my work bring glory to Your name.
""",
            category: "Work",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "Confession and Repentance",
            details: """
O Lord,
I confess that I have sinned against thee
in thought, word, and deed.
I have loved the things I should hate,
and hated the things I should love.

But thou art a God of mercy,
slow to anger and abundant in lovingkindness.
Wash me thoroughly from my iniquity,
and cleanse me from my sin.

Create in me a clean heart, O God,
and renew a right spirit within me.
Restore to me the joy of thy salvation,
and uphold me with thy generous Spirit.
""",
            category: "General",
            source: "Traditional (Adapted from Psalm 51)"
        ),

        SamplePrayer(
            title: "For Health and Healing",
            details: """
Gracious God,
You are the Great Physician,
the source of all healing and health.

I bring before You my concerns for health,
trusting in Your power to heal,
Your wisdom to guide,
and Your love to sustain.

Whether You choose to heal or to give grace to endure,
help me to trust in Your goodness,
to rest in Your sovereignty,
and to find my strength in You alone.
""",
            category: "Health",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "The Holy Spirit",
            details: """
O God the Holy Spirit,
Come as the wind and cleanse me;
Come as the fire and burn;
Come as the dew and refresh.

Convict, convert, consecrate,
until I am wholly thine.

Let me never forget that:
If thou shouldst not breathe into me I cannot live;
If thou shouldst not guide me I cannot move;
If thou shouldst not teach me I cannot learn.

Come as the dove and bring me peace;
Come as the oil and heal my wounds;
Come as living water and quench my thirst.
""",
            category: "General",
            source: "The Valley of Vision"
        ),

        SamplePrayer(
            title: "For Guidance and Direction",
            details: """
Lord, I am uncertain which way to go.
The path before me divides,
and I lack the wisdom to choose rightly.

But You are the Good Shepherd,
and You have promised to lead Your people.
Incline my heart to Your will,
open doors that should be opened,
close doors that should remain shut.

Give me peace in following where You lead,
and patience to wait when You say "not yet."
May Your purposes be accomplished in my life,
for Your glory and my good.
""",
            category: "Guidance",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "For Relationships",
            details: """
Father of love,
You who created us for fellowship with You and one another,
I bring before You my relationships.

Help me to love as You have loved me:
sacrificially, patiently, and without condition.
Give me grace to forgive offenses,
wisdom to speak truth in love,
and humility to seek reconciliation.

Where there is conflict, bring peace;
where there is misunderstanding, bring clarity;
where there is distance, bring closeness.

May all my relationships reflect Your love
and point others to You.
""",
            category: "Relationships",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "Stewardship of Resources",
            details: """
Generous Father,
All that I have comes from Your hand.
You have entrusted me with resources,
not for hoarding, but for stewardship.

Give me wisdom to use what You've given wisely,
generosity to share freely,
and contentment with what You provide.

Help me to remember:
that I am not an owner but a steward,
that earthly treasures are temporary,
and that true riches are found in knowing You.

May I be faithful with little,
that You might trust me with more.
""",
            category: "Finances",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "The Prayer of Humble Access",
            details: """
We do not presume to come to this thy Table, O merciful Lord,
trusting in our own righteousness,
but in thy manifold and great mercies.

We are not worthy so much as to gather up the crumbs under thy Table.
But thou art the same Lord
whose property is always to have mercy.

Grant us therefore, gracious Lord,
so to eat the flesh of thy dear Son Jesus Christ,
and to drink his blood,
that our sinful bodies may be made clean by his body,
and our souls washed through his most precious blood,
and that we may evermore dwell in him, and he in us.
""",
            category: "General",
            source: "Book of Common Prayer"
        ),

        SamplePrayer(
            title: "Evening Prayer",
            details: """
O Lord, support us all the day long,
until the shadows lengthen,
and the evening comes,
and the busy world is hushed,
and the fever of life is over,
and our work is done.

Then in thy mercy,
grant us a safe lodging,
and a holy rest,
and peace at the last.

Forgive the sins of this day,
refresh my soul with thy presence,
and grant me peaceful sleep,
that I may wake to serve thee tomorrow.
""",
            category: "General",
            source: "Traditional (Attributed to John Henry Newman)"
        ),

        SamplePrayer(
            title: "For Missionaries and Ministry Workers",
            details: """
Lord of the Harvest,
I lift up those who have given their lives
to the proclamation of the Gospel
and the service of Your kingdom.

Strengthen them when they are weary,
encourage them when they are discouraged,
protect them from harm,
and provide for all their needs.

Give them wisdom for the challenges they face,
boldness to speak Your truth,
and love for those they serve.

May their labors bear much fruit
for the glory of Your name.
""",
            category: "Ministry",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "Gratitude and Praise",
            details: """
O Lord my God,
I will give thanks to You forever!
You have been my help and my deliverer;
You have sustained me through trials
and blessed me beyond measure.

For breath in my lungs,
for hope in my heart,
for grace that is new every morning,
I give You thanks.

For mercies I've seen
and mercies yet unseen,
for prayers answered "yes"
and prayers answered "not yet,"
I praise Your holy name.

Let gratitude be the song of my heart
all the days of my life.
""",
            category: "Thanksgiving",
            source: "Traditional"
        ),

        SamplePrayer(
            title: "For Wisdom",
            details: """
God of all wisdom,
You have promised that if any lacks wisdom,
they should ask of You,
and You will give generously without reproach.

I come to You acknowledging my need:
I need wisdom for decisions I must make,
insight for problems I must solve,
discernment for choices that lie before me.

Grant me Your wisdom from above:
pure, peaceable, gentle, open to reason,
full of mercy and good fruits.

May I not lean on my own understanding,
but in all my ways acknowledge You,
trusting that You will make my paths straight.
""",
            category: "Guidance",
            source: "Traditional (Based on James 1:5 and Proverbs 3:5-6)"
        )
    ]

    // Filter sample prayers by category
    static func byCategory(_ category: String) -> [SamplePrayer] {
        if category == "All" {
            return all
        }
        return all.filter { $0.category == category }
    }

    // Filter sample prayers by source
    static func bySource(_ source: String) -> [SamplePrayer] {
        return all.filter { $0.source == source }
    }

    // Get all unique sources
    static var allSources: [String] {
        Array(Set(all.map { $0.source })).sorted()
    }
}
