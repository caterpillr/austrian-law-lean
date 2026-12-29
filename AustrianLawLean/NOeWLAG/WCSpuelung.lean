import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen (Datum)

/-!
# NÖ Wasserleitungsanschlussgesetz: WC-Spülungen aus eigener Anlage (§ 2a, § 13 Abs 4)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Wasserleitungsanschlußgesetz (Gesetzesnummer 20000582), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente: § 2a `LNO40021117`, § 13 `LNO40021116`. Frühere Fassungen: § 12 `LNO40004221`, § 13 `LNO40004222` (bis 6. Dezember 2016).

## Geltungsbeginn

§ 2a ist mit der Novelle in das Gesetz gekommen, deren Fassung seit 7. Dezember 2016 gilt: Die früheren Fassungen (§ 1
`LNO40004210`, § 12 `LNO40004221`, § 13 `LNO40004222`) nennen ihn nicht, und § 13 hatte damals keinen Abs 4.

§ 13 Abs 4 ist also erst 2016 angefügt worden, spricht aber vom „Inkrafttreten dieses Gesetzes“, das § 13 Abs 1 auf den
31. Dezember 1969 legt (Abs 2: im Verbandsgebiet der Triestingtal- und Südbahngemeinden 1965).

## Wortlaut

**§ 2a Abs 1 NÖ WLAG:** „Unbeschadet der Ausnahmen gemäß § 2 dürfen in Gebäuden mit Aufenthaltsräumen WC-Spülungen über eine eigene Wasserversorgungsanlage betrieben werden, wenn 1. das Wasserdargebot aus der eigenen Wasserversorgungsanlage für diesen Zweck, ausreicht und 2. das Wasser für diesen Zweck gesundheitlich unbedenklich ist und 3. sichergestellt ist, dass auf Dauer keine Verbindung […] besteht und 4. der Bestand des öffentlichen Wasserversorgungsunternehmens in wirtschaftlicher Beziehung nicht bedroht werden kann (§ 4 Abs. 2).“

**§ 2a Abs 3 NÖ WLAG:** „Sind nach Erteilung einer Genehmigung gemäß Abs. 2 die Voraussetzungen des Abs. 1 Z 1, 2 oder 3 nicht mehr gegeben, ist die Genehmigung mit Bescheid zu entziehen […]“ (Z 4 steht nicht in dieser Aufzählung).

**§ 13 Abs 4 NÖ WLAG:** „Bestehen zum Zeitpunkt des Inkrafttretens dieses Gesetzes WC-Spülungen, die über eine eigene Wasserversorgungsanlage und entsprechend § 2a Abs. 1 Z 1 bis 3 betrieben werden, gelten diese als genehmigt im Sinne des § 2a Abs. 2, wenn dies binnen 2 Jahren ab Inkrafttreten dieses Gesetzes der Behörde (§ 10) gemeldet wird.“

## Lesarten

* Die vier Voraussetzungen sind kumulativ („und“). Jede ist eine Eingabe (`Option Bool`): `some false` heißt: nicht erfüllt,
  `none`: nicht geklärt. Die Wertung „ausreicht“, „gesundheitlich unbedenklich“, „nicht bedroht“ bleibt bei der Eingabe.
* § 2a Abs 3 zählt Z 4 nicht zu den Entziehungsgründen. Das Modell übernimmt das wörtlich: Fällt nur Z 4 weg, ist die
  Entziehung nicht zwingend (Lesart: Der Gesetzgeber wollte die Bedrohung des öffentlichen Unternehmens anders behandeln;
  Grund nicht belegt).
* § 13 Abs 4 hat zwei Lesarten: (A) wörtlich nach der konsolidierten Fassung ab 31. Dezember 1969 (Frist bis Ende 1971), dann
  wäre der 2016 angefügte Absatz beim Anfügen schon abgelaufen; (B) ab Inkrafttreten der Novelle am 7. Dezember 2016 (Frist bis
  Dezember 2018). Das Modell entscheidet nicht: Wo die Lesarten auseinandergehen (Meldung bis 1971 oder 2016 bis 2018), ist das
  Ergebnis `none`; in allen anderen Jahren gilt die Spülung nicht als genehmigt.
* § 13 Abs 4 verlangt außerdem, dass die Spülung beim Inkrafttreten bestand und „entsprechend § 2a Abs. 1 Z 1 bis 3“ betrieben
  wurde; beides sind Eingaben.

* Eingabe ist nur das Meldejahr. Eine Meldung nach dem 7. Dezember 2018 (Rest des Jahres) wäre nach beiden Lesarten
  verspätet, und im Verbandsgebiet (§ 13 Abs 2) wären 1968 bis 1971 nach beiden Lesarten ausgeschlossen; das Modell antwortet
  dort vorsichtig `none`. ‚Bestand beim Inkrafttreten‘ meint je Lesart 1969 oder 2016 und ist eine Eingabe.

## Rechtsprechung

Abfrage wie in `NOeWLAG/Anschlusszwang.lean` (Vwgh, Lvwg, Vfgh). Unter den gelesenen Rechtssätzen sagt keiner etwas zum Inhalt
von § 2a oder § 13 Abs 4 (ein Eintrag führt § 2a nur unter den Normen). Zu § 2a gibt es damit keinen Rechtssatz im Zwischenspeicher; die Texte der übrigen Treffer sind nicht gelesen.

## Befunde

* `voraussetzungen`: Eine nicht erfüllte Voraussetzung macht die Genehmigung unmöglich (`some false`), eine ungeklärte
  ohne feststehenden Mangel lässt sie offen (`none`).
* `entziehung_bei_z3_weggefallen`: Fällt Z 3 (keine Verbindung) weg, ist eine erteilte Genehmigung zu entziehen; Z 4 ist
  nach der Aufzählung des § 2a Abs 3 kein Entziehungsgrund (Lesart, siehe oben) und kommt in `entziehungPflicht` nicht vor.
* `uebergang_abgelaufen`: Eine Meldung im Jahr 2026 bringt die Genehmigungsfiktion des § 13 Abs 4 nach keiner der beiden
  Lesarten mehr.

## Nicht modelliert

* § 2a Abs 1 gilt nur „in Gebäuden mit Aufenthaltsräumen“ und „unbeschadet der Ausnahmen gemäß § 2“: Das Modell setzt ein solches
  Gebäude voraus.
* § 2a Abs 2 (Antrag, Belege von Fachleuten, Bestätigung vor Inbetriebnahme): Verfahren, nicht modelliert.
* § 2a Abs 3 Satz 2 bis 4 (Sofortmaßnahmen, Nachweise, Neuantrag): nicht modelliert.
* § 13 Abs 3 (Hausleitungen aus früherem Recht gelten als hergestellt): nicht modelliert.
* Die Strafbarkeit einer WC-Spülung ohne Genehmigung (§ 12 Abs 1 Z 10): `NOeWLAG/Strafen.lean`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2a, 13 Abs 4 NÖ WLAG | `voraussetzungen`, `uebergang_abgelaufen`

namespace AustrianLawLean.NOeWLAG.WCSpuelung

/-- Kleene-Und: `some false` gewinnt, `some true` nur bei beiden Seiten `some true`, sonst ungeklärt. -/
def und3 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- § 2a Abs 1 Z 1 bis 4 (kumulativ): Wasserdargebot, gesundheitliche Unbedenklichkeit, keine Verbindung, keine Bedrohung. -/
def voraussetzungen (z1 z2 z3 z4 : Option Bool) : Option Bool :=
  und3 (und3 z1 z2) (und3 z3 z4)

/-- § 2a Abs 3: Entziehung, wenn Z 1, 2 oder 3 nicht mehr gegeben sind (Z 4 zählt dafür nicht). `none`: ungeklärt. -/
def entziehungPflicht (z1 z2 z3 : Option Bool) : Option Bool :=
  if [z1, z2, z3].any (· == some false) then some true
  else if [z1, z2, z3].all (· == some true) then some false
  else none

/-- § 13 Abs 4: Die Spülung bestand beim Inkrafttreten, wurde entsprechend § 2a Abs 1 Z 1 bis 3 betrieben und ist
    gemeldet. Meldejahr bis 1971 (Lesart A) oder 2016 bis 2018 (Lesart B): ungeklärt; sonst keine Fiktion. -/
def uebergangGenehmigt (bestandBeiInkrafttreten z1bis3 : Option Bool) (meldeJahr : Nat) : Option Bool :=
  und3 (und3 bestandBeiInkrafttreten z1bis3)
    (if meldeJahr ≤ 1971 then none
     else if meldeJahr ≤ 2015 then some false
     else if meldeJahr ≤ 2018 then none
     else some false)

example : voraussetzungen (some true) (some true) (some true) (some true) = some true := by decide
example : voraussetzungen (some true) (some false) none (some true) = some false := by decide
example : voraussetzungen (some true) (some true) none (some true) = none := by decide

/-- Fällt Z 3 weg, ist zu entziehen; bestehen Z 1 bis 3 fort, nicht (Z 4 kommt in § 2a Abs 3 nicht vor). -/
theorem entziehung_bei_z3_weggefallen :
    entziehungPflicht (some true) (some true) (some true) = some false ∧
    entziehungPflicht (some true) (some true) (some false) = some true := by
  decide

theorem uebergang_grenze_noeWC : uebergangGenehmigt (some true) (some true) 1971 = none ∧
    uebergangGenehmigt (some true) (some true) 1972 = some false ∧
    uebergangGenehmigt (some true) (some true) 2016 = none ∧
    uebergangGenehmigt (some true) (some true) 2018 = none ∧
    uebergangGenehmigt (some true) (some true) 2019 = some false := by
  decide

/-- Ohne Betrieb beim Inkrafttreten hilft auch eine Meldung im offenen Zeitraum nicht. -/
theorem uebergang_ohne_bestand : uebergangGenehmigt (some false) (some true) 2017 = some false := by
  decide

theorem uebergang_abgelaufen : uebergangGenehmigt (some true) (some true) 2026 = some false := by
  decide

/-- Beginn der geltenden Fassung von § 2a (Novelle mit Fassung ab 7. Dezember 2016). -/
def fassungAb : Datum := ⟨2016, 12, 7⟩

/-- § 2a Abs 1 für einen Stichtag: vor dem 7. Dezember 2016 gab es § 2a nicht; `none`. -/
def voraussetzungenAm (stichtag : Datum) (z1 z2 z3 z4 : Option Bool) : Option Bool :=
  if Datum.le fassungAb stichtag then voraussetzungen z1 z2 z3 z4 else none

example : voraussetzungenAm ⟨2016, 12, 6⟩ (some true) (some true) (some true) (some true) = none := by decide
example : voraussetzungenAm ⟨2026, 12, 29⟩ (some true) (some true) (some true) (some true) = some true := by decide

end AustrianLawLean.NOeWLAG.WCSpuelung
