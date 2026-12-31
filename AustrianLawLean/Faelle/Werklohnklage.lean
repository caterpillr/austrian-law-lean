import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.GGG.Pauschalgebuehr

/-!
# Fall 7.4: Die Werklohnklage der Tischlerin

## Sachverhalt

Tina, Tischlerin in Steyr, hat für Karl in Wels eine Küche gebaut. Karl hat den Werklohn von
4 800 Euro nicht bezahlt; Tina verlangt dazu 300 Euro Zinsen. Der Vertrag enthält keine
Gerichtsstandsklausel und keinen vereinbarten Erfüllungsort. Tina will die Forderung einklagen und ohne
Anwalt auskommen. Wels liegt im Sprengel 2, Steyr im Sprengel 3 (im Modell: Kennungen).

Das Gericht erlässt auf Tinas Klage (Zustellung des Zahlungsbefehls an Karl am Tag 100) einen
Zahlungsbefehl, Karl erhebt rechtzeitig Einspruch. Die beiden schließen keinen
Vergleich; das Gericht spricht Tina 3 600 der 4 800 Euro zu. Tinas Kosten (im Sachverhalt vorgegeben)
betragen 1 500 Euro, davon 436 Euro Pauschalgebühr, Karls sonstige Kosten 1 200 Euro. Das Urteil ist vom
15. Oktober 2026 (Annahme, der Fall rechnet sonst mit Tageszahlen; passend zu den 436 Euro Pauschalgebühr, die erst
für Gebührenpflichten ab dem 1. August 2026 gelten, die Klage also nicht vor diesem Tag; Zustellung des Zahlungsbefehls am Tag 100 danach;
das Datum der Entscheidung ist das Urteilsdatum, nicht der Tag der Zustellung) und wird Karl am Tag 200 zugestellt. Karl hat nach Abzug des
Unterhalts nur 100 Euro frei (Mittel 1 000 Euro, notwendiger Unterhalt für ihn und seine Familie, hier
angenommen, 900 Euro) und will berufen; er beantragt Verfahrenshilfe samt Beigebung eines Anwalts, der
Bescheid über die Bestellung wird dem Anwalt am Tag 215 zugestellt. Die Berufungskosten schätzt er auf
1 500 Euro.

Welches Gericht ist zuständig? Braucht Tina einen Anwalt? Was kostet die Klage an Gerichtsgebühren, und
was hätte ein Rückzug vor Zustellung gekostet? Bis wann kann Karl Einspruch erheben? Wer trägt welche
Kosten? Welche Berufungsgründe hat Karl, und bis wann muss er berufen?

## Was der Fall zeigt

Ein Zivilprozess von der Klage bis zur Berufung, mit allen Modulen von AP 31.

* **Zuständigkeit (JN):** 4 800 Euro (die Zinsen zählen nicht, § 54 Abs 2 JN) sind weniger als
  15 000 Euro: Bezirksgericht (§ 49 Abs 1 JN). Örtlich zuständig ist das Gericht in Wels, wo Karl wohnt
  (§§ 65, 66 JN); Steyr kommt nur bei einer urkundlichen Erfüllungsort- oder Gerichtsstandsvereinbarung in
  Betracht (§§ 88, 104 JN), die hier fehlt (`tina_zustaendigkeit`).
* **Anwaltspflicht (§ 27 ZPO):** Bei 4 800 Euro keine absolute Anwaltspflicht; Erweitert Tina in der
  Tagsatzung auf über 5 000 Euro, braucht sie in dieser Tagsatzung keinen Anwalt (§ 27 Abs 3); für das
  weitere Verfahren über 5 000 Euro gilt wieder Abs 1. Eine Klage über 5 200 Euro hätte sie nur mit
  Anwalt führen können. Vor dem Berufungsgericht (höheres Gericht) besteht immer Anwaltspflicht
  (`tina_anwalt`).
* **Mahnverfahren (§ 244 ZPO):** Ein Zahlungsbefehl ergeht (`tina_mahnverfahren`); der Einspruch muss
  binnen vier Wochen eingebracht werden, also bis Tag 128 (§ 248 Abs 2, § 125 Abs 2,
  `karl_einspruch`; ohne § 126 Abs 2).
* **Gerichtsgebühr (GGG TP 1):** 436 Euro Pauschalgebühr, bei Rückzug vor Zustellung ein Viertel
  (109 Euro) (`tina_gebuehr`).
* **Kosten (§ 43 ZPO):** Tina obsiegt mit drei Vierteln (Quote 75 gegen 25). Nach der Quotenkompensation
  des OGH (6 Ob 78/25a) erhält sie für ihre sonstigen Kosten (1 064 Euro) nur den Überhang von 50 %
  (532 Euro), für die Pauschalgebühr drei Viertel (327 Euro), und Karl bekommt für seine Kosten nichts;
  ihr Nettoanspruch gegen Karl sind 859 Euro (`kosten_netto`).
* **Bagatellberufung (§ 501 ZPO):** Der Streitgegenstand 4 800 Euro liegt über 2 700 Euro (Grenze für
  Entscheidungen erster Instanz bis 31. Dezember 2026) und auch über 3 500 Euro (Grenze für Entscheidungen
  danach); Karl kann die Tatsachenrüge erheben. Bei 2 500 Euro wäre sie ausgeschlossen (`karl_berufung`).
  Bei 3 000 Euro käme es auf das Datum der Entscheidung erster Instanz an (Urteil 2026: Tatsachenrüge
  zulässig, Urteil 2027: nicht; siehe `Aenderungen.lean`, Änderungstest 17).
* **Verfahrenshilfe (§§ 63, 64, 464 Abs 3 ZPO):** Karl bekommt für die Berufungskosten teilweise
  Verfahrenshilfe (1 400 von 1 500 Euro befreit), der Anwalt kann beigegeben werden (die Berufung vor
  einem höheren Gericht erfordert einen), und die Berufungsfrist beginnt erst mit der Zustellung an den
  Anwalt: Tag 215, Ende Tag 243 statt Tag 228, also 15 Tage später, nicht vier Wochen
  (`karl_verfahrenshilfe`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
JN §§ 49 (`NOR40229287`), 54 (`NOR12020833`), 65 (`NOR12020844`), 66 (`NOR12020845`), 88
(`NOR40070368`), 104 (`NOR40283013`); ZPO §§ 27 (`NOR40106053`), 43 (`NOR12020174`), 63
(`NOR40132674`), 64 (`NOR40243638`), 244 (`NOR40106062`), 248 (`NOR40030230`), 464 (`NOR12039811`), 501
(`NOR40106070`, ab 1. Jänner 2027 `NOR40279836`, Übergang § 636 Abs 7 `NOR40283030`), 125 (`NOR12020258`), 126 (`NOR40138482`), 222 (`NOR40124564`); GGG Art 1 § 32 mit Tarifpost 1
(`NOR40280379`), § 2 (`NOR40279819`).

## Nicht modelliert

* Die Zustellung selbst, die Berechnung der Fristen nach Samstag, Sonntag und Feiertag (§ 126 Abs 2 ZPO) und die Hemmung der Notfristen (§ 222 ZPO), die
  Pauschalgebühr der Berufung (Tarifpost 2) und die Gebührenbefreiung durch Verfahrenshilfe im Einzelnen.
* Die Kostenentscheidung im Mahnverfahren, die Tarife (RATG, AHK) und welche Kosten „notwendig“ sind
  (§ 41 Abs 1 ZPO, Ermessen des Gerichts): die Beträge sind im Sachverhalt vorgegeben.
* Ob Tina oder Karl in der Sache recht hat (Werkvertrag, Mängel, Gewährleistung).
* Die Verjährung des Werklohns (§ 1486 Z 1 ABGB, drei Jahre; Fristrechnung und Hemmung siehe `ABGB.Verjaehrung`): hier wird
  nur die Verfahrensfrist, nicht die Verjährung der Forderung geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.4: Die Werklohnklage der Tischlerin (JN, ZPO, GGG) | `tina_zustaendigkeit`, `tina_anwalt`, `kosten_netto`, `karl_verfahrenshilfe`

namespace AustrianLawLean.Faelle.Werklohnklage

open JN.Zustaendigkeit ZPO.Verfahrensgang ZPO.Kosten ZPO.Verfahrenshilfe GGG.Pauschalgebuehr

/-- Karl wohnt in Wels (Sprengel 2); eine Vereinbarung gibt es nicht. -/
def lage : Gerichtsstandslage := { wohnsitze := [2] }

/-- Teil 1: Bezirksgericht (Zinsen zählen nicht), örtlich nur Wels; auch mit Steyr als Erfüllungsort
    änderte sich nichts ohne Urkunde. -/
theorem tina_zustaendigkeit :
    sachlichZustaendig none false (streitwert 480000 30000) = .bezirksgericht ∧
    moeglicheGerichte lage false true false = [2] ∧
    moeglicheGerichte { lage with erfuellungsort := some 3 } false true false = [2] ∧
    moeglicheGerichte { lage with erfuellungsort := some 3, erfuellungsortUrkundlich := true }
      false true false = [2, 3] := by
  decide

/-- Teil 2: Keine absolute Anwaltspflicht beim Bezirksgericht, auch nicht bei Erweiterung in der
    Tagsatzung; ein Klagebetrag von 5 200 Euro schon; vor dem Berufungsgericht immer. -/
theorem tina_anwalt :
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 480000 } = false ∧
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 600000, erweiterungOderVergleich := true }
      = false ∧
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 520000 } = true ∧
    absoluteAnwaltspflicht .hoehereGerichte { streitwert := 360000 } = true := by
  decide

/-- Teil 3: Der Zahlungsbefehl ergeht; ein Auslandswohnsitz oder eine unschlüssige Klage hätte ihn
    verhindert. -/
theorem tina_mahnverfahren :
    mahnverfahren { betrag := 480000 } = .zahlungsbefehl ∧
    mahnverfahren { betrag := 480000, ausland := true } = .keinZahlungsbefehl .ausland ∧
    mahnverfahren { betrag := 480000, unschluessig := true } = .keinZahlungsbefehl .unschluessig := by
  decide

/-- Teil 4: Zustellung des Zahlungsbefehls am Tag 100, Einspruch bis Tag 128. -/
theorem karl_einspruch :
    fristEnde 100 = 128 ∧ rechtzeitig 100 128 = true ∧ rechtzeitig 100 129 = false := by
  decide

/-- Teil 5: Pauschalgebühr 436 Euro, bei Rückzug vor Zustellung 109 Euro, bei Vergleich in der ersten
    Tagsatzung 218 Euro. -/
theorem tina_gebuehr :
    pauschalgebuehr .streitig 480000 .normal = 43600 ∧
    pauschalgebuehr .streitig 480000 .rueckzugVorZustellung = 10900 ∧
    pauschalgebuehr .streitig 480000 .vergleichErsteTagsatzung = 21800 := by
  decide

/-- Teil 6: Tina erhält 3 600 von 4 800 Euro: Teilung nach dem Obsiegen; netto zahlt Karl 859 Euro
    (Überhang 50 % von 1 064 Euro plus 3/4 von 436 Euro Pauschalgebühr; Karl bekommt für seine Kosten
    nichts, weil er nur zu 25 % obsiegt). Bei Aufheben gäbe es keine Verrechnung. -/
theorem kosten_netto :
    kostenfolge 480000 360000 {} = .geteilt 360000 480000 ∧
    kostenfolge 480000 360000 { aufheben := true } = .aufgehoben ∧
    netto 106400 120000 43600 0 480000 360000 = 85900 := by
  decide

/-- Teil 7: Berufung. Beim Streitgegenstand 4 800 Euro ist die Tatsachenrüge zulässig, bei 2 500 Euro
    nicht; Nichtigkeit und rechtliche Beurteilung gehen immer. -/
theorem karl_berufung :
    berufungsgrundZulaessig ⟨2026, 10, 15⟩ 480000 false .uebrige = true ∧
    berufungsgrundZulaessig ⟨2026, 10, 15⟩ 250000 false .uebrige = false ∧
    berufungsgrundZulaessig ⟨2026, 10, 15⟩ 250000 false .unrichtigeRechtlicheBeurteilung = true := by
  decide

/-- Teil 8: Verfahrenshilfe für Karl. Mittel 1 000 Euro, notwendiger Unterhalt 900 Euro (Annahme),
    Berufungskosten 1 500 Euro: Teilbewilligung (1 400 Euro befreit). Der Anwalt kann beigegeben
    werden, weil die Berufung vor dem höheren Gericht Anwaltspflicht auslöst; die Berufungsfrist
    beginnt mit der Zustellung an den Anwalt (Tag 215) und endet am Tag 243 statt am Tag 228. -/
theorem karl_verfahrenshilfe :
    bewilligung (.natuerlich 100000 90000) 150000 false = .teilweise 140000 ∧
    anwaltBeigebbar (absoluteAnwaltspflicht .hoehereGerichte { streitwert := 360000 }) false = true ∧
    umfangZulaessig .rechtsanwalt .teilweise = false ∧
    fristEnde (berufungsfristBeginn 200 .keine) = 228 ∧
    fristEnde (berufungsfristBeginn 200 (.bestellt 215)) = 243 := by
  decide

end AustrianLawLean.Faelle.Werklohnklage
