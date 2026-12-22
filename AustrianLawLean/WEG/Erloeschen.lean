import AustrianLawLean.Grundlagen.Wertung

/-!
# Erlöschen des Wohnungseigentums und Aufhebung der Gemeinschaft (§ 35 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 35 (`NOR40029920`).

Zitate:
* **§ 35 WEG 2002:**
  * § 35 Abs 1: „Das Wohnungseigentum erlischt durch den Untergang des Gegenstands des Wohnungseigentums oder durch die Einverleibung der Löschung auf Grund eines Verzichts des Wohnungseigentümers; die Einverleibung der Löschung auf Grund eines Verzichts bedarf der Zustimmung der Wohnungseigentümer und der Buchberechtigten, deren Rechte den Mindestanteil belasten.“
  * § 35 Abs 2: „Die Gemeinschaft des Eigentums an der Liegenschaft kann erst aufgehoben werden, nachdem das auf der Liegenschaft erworbene Wohnungseigentum erloschen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 35 (8). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* § 35 Abs 1, OGH **RS0118636** (`ECLI:AT:OGH0002:2003:RS0118636`, 5Ob109/03w; 5Ob220/04w; 5Ob110/08z; 5Ob12/10s; 5Ob164/12x; 5Ob100/16s; 5Ob128/21s; 5Ob122/22k; 2022-08-29): »Die endgültig feststehende Nichterrichtung eines ursprünglich geplanten und in die Wohnungseigentumsbegründung einbezogenen Objekts ist dessen Untergang gleichzuhalten«
* § 35 Abs 1, OGH **RS0121905** (`ECLI:AT:OGH0002:2007:RS0121905`, 5Ob26/07w; 5Ob187/07x (5Ob188/07v); 5Ob227/12m; 5Ob111/15g; 5Ob176/25f; 2025-12-18): »Nur dann, wenn die Maßnahme nicht mehr als Erhaltungsmaßnahme qualifiziert werden kann, weil die Kosten des Aufwands im Verhältnis zum Wert der Gesamtliegenschaft wirtschaftlich unvertretbar sind, liegt keine Instandhaltungspflicht nach § 30 Abs 1 Z 1 bzw § 28 Abs 1 Z 1 mehr vor, was im konkreten Fall zum rechtlichen Untergang des Wohnungseigentums führen könnte.«
* § 35 Abs 2, OGH **RS0121971** (`ECLI:AT:OGH0002:2007:RS0121971`, 5Ob68/07x; 5Ob12/09i; 5Ob63/10s; 5Ob94/10z; 3Ob170/14t; 5Ob100/16s; 5Ob60/22t; 5Ob114/22h; 5Ob25/25z; 2025-09-23): »Einer wirklichen und gänzlichen Aufhebung der Gemeinschaft durch Zivilteilung nach § 830 ABGB bei gemischten Anlagen steht aber § 35 Abs 2 WEG 2002 entgegen.«
* § 35 Abs 2, OGH **RS0125003** (`ECLI:AT:OGH0002:2009:RS0125003`, 5Ob12/09i; 5Ob94/10z; 5Ob100/16s; 2016-07-11): »Einer wirklichen und gänzlichen Aufhebung der Gemeinschaft durch Zivilteilung nach § 830 ABGB bei gemischten Anlagen, also einer Aufhebung auch des bereits vorhandenen Wohnungseigentums, steht § 35 Abs 2 WEG 2002 entgegen (5 Ob 68/07x).«
* § 35 Abs 2, OGH **RS0126321** (`ECLI:AT:OGH0002:2010:RS0126321`, 5Ob94/10z; 2010-10-21): »Es fehlen zureichende Gründe für eine teleologische Reduktion des § 35 Abs 2 WEG 2002 im Sinne der Zulässigkeit der Zivilteilung (nur) der schlichten Miteigentumsanteile im Mischhaus ohne vorheriges Erlöschen bestehenden Wohnungseigentums.« (keine Zivilteilung nur der schlichten Anteile).
* § 35 Abs 2, OGH **RS0082995** (`ECLI:AT:OGH0002:1966:RS0082995`, 7Ob384/65 (7Ob385/65); 7Ob3/67; 5Ob47/01z; 5Ob68/07x; 5Ob12/09i; 5Ob94/10z; 5Ob100/16s; 2016-07-11): »Ist auch nur mit einzelnen Miteigentumsanteilen Wohnungseigentum verbunden, kann die Eigentumsgemeinschaft gegen den Willen der Wohnungseigentümer auch nicht hinsichtlich der anderen Miteigentumsanteile aufgehoben werden.«

Nicht übernommen:
* RS0083256 (§ 21 Abs 2 WEG 1975, Aufhebungsklage und Ausschließung): frühere Fassung; der Ausschluss steht in § 36 (`Ausschluss`).
* RS0130885 (§ 37 Abs 5 Satz 1 nicht analog um § 35 Abs 2 zu erweitern): bei § 37 gerechnet (`BewerberAnsprueche.verwaltungsregelnGelten`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 35 Abs 1 zählt zwei Gründe auf, ohne ‚nur‘; über andere sagt der Satz nichts.
* § 35 Abs 2 sagt nur, wann nicht aufgehoben werden kann; nach dem Erlöschen folgt aus ihm allein nichts.

## Befunde

* **Gründe (`erloschen35_beispiele`):** Untergang (auch endgültige Nichterrichtung) oder einverleibte Löschung auf Grund Verzichts.
* **Zustimmungen (`verzicht35_beispiele`).**
* **Sperre (`aufhebung35_beispiele`):** Solange das Wohnungseigentum besteht, keine Aufhebung der Gemeinschaft, auch nicht für die schlichten Anteile; die Begründung weiteren Wohnungseigentums bleibt möglich.

**Annahmen:** Die Zustimmenden werden als Listen ihrer Erklärungen geführt.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 14 Mutanten, 14 gültig, 14 getötet, 0 überlebt.

## Nicht modelliert

* Die Folgen des Erlöschens für Nutzwerte und Parifizierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 35 WEG 2002, OGH RS0118636, RS0121905, RS0121971, RS0125003, RS0126321, RS0082995 | `erloschen35_beispiele`, `verzicht35_beispiele`, `aufhebung35_beispiele`

namespace AustrianLawLean.WEG.Erloeschen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Zum Untergang des Gegenstands. -/
structure Untergang35 where
  /-- Der Gegenstand ist untergegangen (Wertung; auch wenn die Sanierung wirtschaftlich unvertretbar ist, RS0121905: „könnte“). -/
  untergang : Wertung
  /-- Ein geplantes, in die Begründung einbezogenes Objekt wird endgültig nicht errichtet (RS0118636). -/
  endgueltigNichtErrichtet : Bool

/-- § 35 Abs 1 erster Halbsatz mit RS0118636: Erlischt das Wohnungseigentum? Durch Untergang (einschließlich endgültiger Nichterrichtung) oder durch die
    Einverleibung der Löschung auf Grund Verzichts. Ohne einen der Gründe sagt der Satz nichts (`offen`); er sagt „oder“, nicht „nur“.

    @key p35/abs1 -/
def erloschen35 (u : Untergang35) (loeschungEinverleibt : Bool) : Wertung :=
  if loeschungEinverleibt || u.endgueltigNichtErrichtet || u.untergang = .ja then .ja else .offen

/-- Jeder Grund genügt. -/
theorem erloschen35_beispiele :
    erloschen35 ⟨.ja, false⟩ false = .ja ∧ erloschen35 ⟨.nein, true⟩ false = .ja ∧ erloschen35 ⟨.nein, false⟩ true = .ja ∧
    erloschen35 ⟨.nein, false⟩ false = .offen ∧ erloschen35 ⟨.offen, false⟩ false = .offen := by decide

/-- § 35 Abs 1 zweiter Halbsatz: Die Einverleibung der Löschung auf Grund eines Verzichts bedarf der Zustimmung der (übrigen) Wohnungseigentümer und der
    Buchberechtigten, deren Rechte den Mindestanteil belasten. -/
def loeschungAufVerzichtZulaessig (eigentuemerZustimmen buchberechtigteZustimmen : List Bool) : Bool :=
  eigentuemerZustimmen.all id && buchberechtigteZustimmen.all id

/-- Eine fehlende Zustimmung hindert. -/
theorem verzicht35_beispiele :
    loeschungAufVerzichtZulaessig [true, true] [true] = true ∧ loeschungAufVerzichtZulaessig [true, false] [true] = false ∧
    loeschungAufVerzichtZulaessig [true] [false] = false ∧ loeschungAufVerzichtZulaessig [true] [] = true := by decide

/-- Was aufgehoben oder geteilt werden soll. -/
inductive Teilungsbegehren35 where
  /-- Wirkliche Aufhebung der Gemeinschaft (Zivilteilung nach § 830 ABGB), auch nur der schlichten Anteile. -/
  | zivilteilung
  /-- Begründung weiteren Wohnungseigentums am schlichten Miteigentum (RS0121971). -/
  | weiteresWohnungseigentum
  deriving DecidableEq, Repr

/-- § 35 Abs 2: Aufgehoben werden kann erst, nachdem das Wohnungseigentum erloschen ist (notwendig; `nein` solange es besteht, auch bei nur einzelnen Anteilen,
    RS0082995, RS0125003, RS0126321). Die Begründung weiteren Wohnungseigentums ist nicht gesperrt (RS0121971). Nach dem Erlöschen sagt der Satz nichts weiter.

    @key p35/abs2 -/
def aufhebungNachAbs2 (wohnungseigentumBesteht : Bool) (b : Teilungsbegehren35) : Wertung :=
  if wohnungseigentumBesteht && b = .zivilteilung then .nein else .offen

/-- Die Zivilteilung ist gesperrt, solange Wohnungseigentum besteht. -/
theorem aufhebung35_beispiele :
    aufhebungNachAbs2 true .zivilteilung = .nein ∧ aufhebungNachAbs2 true .weiteresWohnungseigentum = .offen ∧
    aufhebungNachAbs2 false .zivilteilung = .offen ∧ aufhebungNachAbs2 false .weiteresWohnungseigentum = .offen := by decide

end AustrianLawLean.WEG.Erloeschen
