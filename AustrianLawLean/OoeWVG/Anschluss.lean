import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen (Datum)

/-!
# Oö. Wasserversorgungsgesetz 2015: Anschlusspflicht (§ 5 Abs 1, § 6 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Wasserversorgungsgesetz 2015 (Gesetzesnummer 20000819), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente: § 5 `LOO40016487`, § 6 `LOO40016488` (beide seit 1. April 2015). Die Begriffe stehen in § 3 `LOO40016485`.
Das frühere Oö. Wasserversorgungsgesetz (LGBl. Nr. 24/1997) ist mit Inkrafttreten außer Kraft getreten (§ 14 Abs 2).

## Geltungsbeginn

§ 5 und § 6 gelten seit 1. April 2015 (§ 14 Abs 1: am Monatsersten nach der Kundmachung). Für Objekte, deren Anschluss
vor diesem Zeitpunkt bestand, gilt § 14 Abs 4: Bestehende Anschlüsse, die einer Verpflichtung nach bisherigem Recht
entsprechen, gelten als Anschlussverpflichtung (Eingabe `altAnschluss`, auch bei mehr als 50 m); eine Bezugspflicht besteht nur,
wenn § 5 Abs 1 erfüllt ist (nicht modelliert). Rechtskräftige Ausnahmen bleiben aufrecht (§ 14 Abs 5).

## Wortlaut

**§ 5 Abs 1 Z 2 Oö. WVG 2015:** „die kürzeste, in Luftlinie gemessene Entfernung zwischen dem auf den Erdboden projizierten am weitesten Richtung Versorgungsleitung vorspringenden Teil des Objektes (Messpunkt) und dem für den Anschluss in Betracht kommenden Strang der Versorgungsleitung […] nicht mehr als 50 Meter beträgt.“

**§ 6 Abs 1 Z 2 Oö. WVG 2015:** „wenn Objekte (bereits) durch eine Wassergenossenschaft tatsächlich versorgt werden.“

## Lesarten

* Die Entfernung ist die Luftlinie zwischen Messpunkt und Versorgungsstrang (Eingabe in Zentimetern). Dass der Messpunkt
  auf den Erdboden projiziert wird, ist Teil der Eingabe.
* „nicht mehr als 50 Meter“ ist eine Obergrenze: genau 50 m fällt noch unter die Anschlusspflicht.
* Die Anschlusspflicht setzt beide Merkmale der Z 1 und Z 2 voraus (kumulativ, „und“). Das Modell wertet die Entfernung
  zuerst aus (feststehend), dann den Bedarf (Eingabe, `none` = nicht geklärt).
* Eine bewilligte Ausnahme nach § 6 Abs 2 und eine nach § 14 Abs 5 fortwirkende alte Ausnahme (Eingabe `ausnahmeBewilligt`)
  heben die Pflicht auf.
* Vorausgesetzt ist, dass ein „Objekt“ im Sinn des § 3 Z 4 (Gebäude mit Wasserverbrauch) vorliegt und eine
  Gemeinde-Wasserversorgungsanlage (§ 3 Z 2) besteht.

* § 6 Abs 1 Z 1 befreit nur „Betriebswasserleitungen öffentlicher Eisenbahnen“. Die Eingabe `eisenbahn` meint, dass das
  Objekt selbst eine solche Leitung ist; ein Wohnhaus der Bahn fällt nicht darunter.

## Rechtsprechung

Abgefragt unter dem Namen des Gesetzes 1997 (‚WasserversorgungsG OÖ 1997‘): Vwgh 39 Treffer, Lvwg 0. Gelesen sind die 14 neuesten
Rechtssätze zu den rechenbaren Bestimmungen; sie zitieren die Nummern des alten Gesetzes (§ 3 Abs 2 Z 3), behandeln aber zum Teil
§ 6 Abs 2 Z 4 des heutigen (siehe `OoeWVG/Ausnahmen.lean`). Zu § 5 Abs 1 (50 m, Bedarf) ist unter den gelesenen Rechtssätzen keiner.

## Befunde

* `grenze_50m`: Bei genau 50 m (5 000 cm) und vollständiger Deckung des Bedarfs besteht die Anschlusspflicht, bei 50 m und
  einem Zentimeter nicht mehr.
* `genossenschaft_befreit`: Wird das Objekt bereits von einer Wassergenossenschaft versorgt, besteht für jede übrige
  Eingabe keine Pflicht (§ 6 Abs 1 Z 2).
* `feststehend_schlaegt_offen_ooeAnschluss`: Zum Beispiel ergibt eine Entfernung von 60 m ohne alten Anschluss „keine Pflicht“, auch
  wenn der Bedarf ungeklärt ist. Mit altem Anschluss (§ 14 Abs 4) besteht die Pflicht (`alter_anschluss_bleibt`).

## Nicht modelliert

* § 5 Abs 2 (Bezugspflicht und Wirkung der Anschlusspflicht): Der Umfang der Bezugspflicht ist nicht modelliert; die Ausnahme
  von der Bezugspflicht steht in `OoeWVG/Ausnahmen.lean`.
* § 5 Abs 3 (Fristen für die Herstellung der Einrichtungen: sechs Monate nach Fertigstellung der öffentlichen Leitung) und
  § 5 Abs 4 (keine Verbindung zu eigenen Anlagen): nicht modelliert.
* § 5 Abs 5 (Bescheid und Hinweis auf Ausnahme): Die Fristfrage ist in `OoeWVG/Ausnahmen.lean` modelliert.
* § 6 Abs 1 Z 1 (Betriebswasserleitungen der Eisenbahnen): als Eingabe, nicht aus dem Eisenbahngesetz geprüft.
* § 6 Abs 3 (Ausnahme für Nutzwasser): nicht modelliert.
* § 8 (Inanspruchnahme fremder Grundstücke), § 9 (Wasserleitungsordnung, Gemeinderat), § 11 (Behörde: Bürgermeister bzw.
  Magistrat, Bezirksverwaltungsbehörde für §§ 8 und 13), § 12 (dingliche Wirkung): nicht modelliert.
* § 13 (Strafen bis 1 000 Euro je Verstoß gegen §§ 5 Abs 5, 6 Abs 4 und Wasserleitungsordnung): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 6 Oö. WVG 2015 | `grenze_50m`, `genossenschaft_befreit`

namespace AustrianLawLean.OoeWVG.Anschluss

/-- Ergebnis der Anschlusspflicht nach § 5 Abs 1 und § 6 Abs 1. `keine`: eine Befreiung steht fest oder, ohne alten
    Anschluss (§ 14 Abs 4), die Entfernung ist über 50 m. `offen`: Entfernung im Rahmen, Bedarf ungeklärt. -/
inductive Pflicht where
  | besteht
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Objekt. -/
structure Objekt where
  /-- § 5 Abs 1 Z 1: der zu erwartende Wasserbedarf kann von der öffentlichen Anlage voll befriedigt werden. -/
  bedarfVollGedeckt : Option Bool
  /-- § 5 Abs 1 Z 2: Luftliniendistanz Messpunkt – Versorgungsstrang in Zentimetern. -/
  luftlinieCm : Nat
  /-- § 6 Abs 1 Z 1: die Anschlussfrage betrifft eine Betriebswasserleitung öffentlicher Eisenbahnen selbst (nicht etwa ein
      Wohnhaus der Bahn). -/
  eisenbahn : Bool
  /-- § 6 Abs 1 Z 2: bereits tatsächlich durch eine Wassergenossenschaft versorgt. -/
  genossenschaft : Bool
  /-- § 6 Abs 2 und § 14 Abs 5: eine Ausnahme von der Anschlusspflicht ist bewilligt und noch aufrecht. -/
  ausnahmeBewilligt : Bool
  /-- § 14 Abs 4: am 1. April 2015 tatsächlich bestehender Anschluss, der einer Verpflichtung nach bisherigem Recht entspricht. -/
  altAnschluss : Bool

/-- § 5 Abs 1 mit § 6 Abs 1: Befreiungen zuerst, dann der alte Anschluss (§ 14 Abs 4), dann die Entfernung, dann der Bedarf. -/
def anschlusspflicht (o : Objekt) : Pflicht :=
  if o.eisenbahn || o.genossenschaft || o.ausnahmeBewilligt then .keine
  else if o.altAnschluss then .besteht
  else if 5000 < o.luftlinieCm then .keine
  else match o.bedarfVollGedeckt with
    | some true => .besteht
    | some false => .keine
    | none => .offen

/-- Beispiel: Objekt im Versorgungsbereich mit Bedarf gedeckt, ohne Befreiung. -/
def muster (cm : Nat) : Objekt :=
  { bedarfVollGedeckt := some true, luftlinieCm := cm, eisenbahn := false, genossenschaft := false, ausnahmeBewilligt := false, altAnschluss := false }

/-- Grenze: genau 50 m besteht die Pflicht, 50 m und 1 cm nicht. -/
theorem grenze_50m : anschlusspflicht (muster 5000) = .besteht ∧ anschlusspflicht (muster 5001) = .keine := by
  decide

/-- Wassergenossenschaft befreit, auch bei geringer Entfernung und gedecktem Bedarf. -/
theorem genossenschaft_befreit (o : Objekt) (h : o.genossenschaft = true) : anschlusspflicht o = .keine := by
  simp [anschlusspflicht, h]

/-- Feststehend schlägt offen, am Beispiel: 60 m ohne alten Anschluss ergibt „keine Pflicht“, auch bei ungeklärtem Bedarf. -/
theorem feststehend_schlaegt_offen_ooeAnschluss :
    anschlusspflicht { muster 6000 with bedarfVollGedeckt := none } = .keine := by
  decide

/-- Ungeklärter Bedarf bei Entfernung im Rahmen: offen. -/
theorem ungeklaert_offen_ooeAnschluss :
    anschlusspflicht { muster 3000 with bedarfVollGedeckt := none } = .offen := by
  decide

/-- Eine bewilligte Ausnahme (§ 6 Abs 2 oder fortwirkend nach § 14 Abs 5) hebt die Pflicht auf. -/
theorem bewilligte_ausnahme_ooeAnschluss :
    anschlusspflicht { muster 300 with ausnahmeBewilligt := true } = .keine := by
  decide

/-- Ein alter Anschluss (§ 14 Abs 4) wirkt auch jenseits der 50 m als Anschlussverpflichtung. -/
theorem alter_anschluss_bleibt :
    anschlusspflicht { muster 6000 with altAnschluss := true } = .besteht ∧ anschlusspflicht (muster 6000) = .keine := by
  decide

/-- Beispiele für alle Ergebnisse. -/
example : anschlusspflicht (muster 300) = .besteht := by decide
example : anschlusspflicht { muster 300 with bedarfVollGedeckt := some false } = .keine := by decide
example : anschlusspflicht { muster 300 with eisenbahn := true } = .keine := by decide

/-- Beginn der Fassung von § 5 und § 6 (1. April 2015, § 14 Abs 1). -/
def fassungAb : Datum := ⟨2015, 4, 1⟩

/-- Anschlusspflicht für einen Stichtag: vor dem 1. April 2015 ungeklärt (`offen`), das Modell kennt das alte Recht nicht. -/
def anschlusspflichtAm (stichtag : Datum) (o : Objekt) : Pflicht :=
  if Datum.le fassungAb stichtag then anschlusspflicht o else .offen

example : anschlusspflichtAm ⟨2015, 3, 31⟩ (muster 300) = .offen := by decide
example : anschlusspflichtAm ⟨2026, 12, 29⟩ (muster 4500) = .besteht := by decide

end AustrianLawLean.OoeWVG.Anschluss
