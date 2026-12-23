import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Aufzugsgesetz 2006: regelmäßige Überprüfung, Prüfintervalle und Toleranz (§ 11 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000022, „Wiener Aufzugsgesetz 2006“,
StF LGBl. Nr. 68/2006; Änderungen u. a. LGBl. 34/2009, 35/2013, 17/2016, 71/2018, 28/2023). Die Dokumentnummer (NOR) ist
noch nicht ermittelt: die Landesrecht-Seite nennt nur die Gesetzesnummer (CC BY 4.0).

Zitat (wörtlich, vollständige Aufzählung):
* **§ 11 Abs 2** (Wiener Aufzugsgesetz 2006): „Personenaufzüge, deren Fahrkörbe nur an einem Tragmittel hängen, sind in
  Abständen von 6 Monaten, sonstige Aufzüge zur Personenbeförderung sowie Fahrtreppen und Fahrsteige in Abständen von 12
  Monaten, Güteraufzüge, ausgenommen Kleingüteraufzüge, Hubtische zur ausschließlichen Güterbeförderung sowie Aufzüge innerhalb
  einer Nutzungseinheit, in Abständen von 24 Monaten und Kleingüteraufzüge in Abständen von 36 Monaten zu überprüfen. Die genannten
  Fristen dürfen um maximal 3 Monate überschritten werden. Der Stichtag für die nächst fällige regelmäßige Überprüfung bleibt
  dadurch unberührt.“

## Annahmen und Lesarten

1. **Lesart Fälligkeit.** Für bestehende Aufzüge bestimmt § 21 Abs 6 den Stichtag nach dem Datum der letzten durchgeführten
   Überprüfung (Z. 823 des RIS-Textes); für neue Anlagen kommt er aus der Abnahmeprüfung (nicht gelesen). Das Modell führt den Stichtag als Eingabe `faelligkeit`.
2. **Lesart Toleranz.** Die Frist darf um höchstens 3 Monate überschritten werden: eine Überprüfung ist rechtzeitig, wenn sie
   am Stichtag oder spätestens an dem Tag, der drei Monate danach kalendarisch entspricht (`Datum.plusMonate`, Klemmregel:
   31. August + 3 Monate = 30. November), stattfindet. Ob der Tag selbst ein Feiertag oder Wochenende ist, ist hier nicht
   berücksichtigt (keine Verschiebungsregel im Modell; Fristende nach § 33 AVG wäre ein eigener Parameter).
3. **Lesart Nutzungseinheit.** Die Aufzählung nennt „Aufzüge innerhalb einer Nutzungseinheit“ in der 24-Monats-Gruppe, ohne
   Bezug zur Person der Beförderung. Ein Personenaufzug in einer Nutzungseinheit fällt sowohl unter die 6- und 12-Monats-Gruppe als
   auch unter die 24-Monats-Gruppe. Das Modell lässt diesen Fall offen (`none`), statt eine der beiden Lesarten zu wählen.
4. **Einordnung der Anlage.** Welche Gruppe zutrifft, ist eine Tatfrage (Bauart, Tragmittel, Nutzmasse, Nutzungseinheit). Das
   Modell nimmt die Gruppe als Eingabe und prüft nicht, ob die Anlage ein Kleingüteraufzug ist (Begriff in § 2 nicht gelesen).

## Geltungsbeginn

Die Fassung vom 23. Dezember 2026 ist die geltende. Das Gesetz tritt drei Monate nach der Kundmachung der Stammfassung
(LGBl. Nr. 68/2006) in Kraft (§ 23 Inkrafttreten, Z. 895 des RIS-Textes); das Kundmachungsdatum ist nicht gelesen (offen).
Die Übergangsbestimmungen (ab Z. 807 des RIS-Textes, zur Novelle LGBl. Nr. 28/2023 ab Z. 932) betreffen anhängige Verfahren,
Treppenschrägaufzüge und in § 21 Abs 6 den Stichtag bestehender Aufzüge (Letzte Überprüfung); § 11 Abs 2 selbst bleibt unverändert gelesen. Ob § 11 Abs 2 in früheren Fassungen (Novellen 2009, 2013, 2016, 2018, 2023) anders
lautete, ist nicht geprüft (offen): die Aussagen gelten nur für die geltende Fassung.

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“, Rechtssatz und Text): Treffer betreffen andere Fragen
(Anliegerbeitrag, Bauordnung, Aufzug in Oberösterreich). Zu § 11 Abs 2 Wiener Aufzugsgesetz 2006 wurde keine Entscheidung
gefunden. Das ist eine Aussage über die Suche, nicht über die Rechtslage: Die Treffer sind nicht auf Anwendung von § 11 Abs 2
geprüft.

## Befunde

* `rechtzeitig`: Die Toleranz von drei Monaten ist an drei Stellen geprüft (Grenze, Klemmregel, Ende der Toleranz).
* `naechsterStichtag`: Der Folgestichtag hängt nur am Stichtag und am Intervall, nicht am Tag der Überprüfung (wörtlich
  „bleibt dadurch unberührt“).
* Für „innerhalb einer Nutzungseinheit“ gibt es kein Intervall (`none`); die Lesart entscheidet das Modell nicht.

## Nicht modelliert

* § 11 Abs 1 und 3 bis 6 (Gutachten, Aufzugsbuch, Mängelfrist, Wärter, außerordentliche Überprüfung).
* § 12 Abs 8b (Erstreckung der Betriebskontrollen auf viermal jährlich für Anlagen mit Fernüberwachung unter den Voraussetzungen der Ziffern 1 bis 5; betrifft die Betriebskontrolle, nicht die regelmäßige Überprüfung nach § 11): die Voraussetzungen sind Tatfragen, nicht gerechnet.
* Aufzugsprüfer, Berufsanerkennung (§§ 16a bis 16q), Betreuungsunternehmen, Sicherheitsprüfung und Maßnahmenfristen (§ 22).
* Übergangsbestimmungen (ab Z. 807 des RIS-Textes) und Inkrafttreten (§ 0, Z. 895 des RIS-Textes): nicht auf bestehende Anlagen geprüft.
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 11 Abs 2 Wiener Aufzugsgesetz 2006 (Intervalle, Toleranz, Stichtag) | `rechtzeitig`, `naechsterStichtag`

namespace AustrianLawLean.WrAufzG.Pruefung

open AustrianLawLean.Grundlagen

/-- Anlagengruppen des § 11 Abs 2 (Wortlaut-Aufzählung). -/
inductive Anlage where
  /-- Personenaufzug, dessen Fahrkorb nur an einem Tragmittel hängt. -/
  | personenMitEinemTragmittel
  /-- sonstige Aufzüge zur Personenbeförderung, Fahrtreppen und Fahrsteige. -/
  | personenSonstigOderFahrtreppe
  /-- Güteraufzüge ohne Kleingüteraufzüge, Hubtische zur ausschließlichen Güterbeförderung. -/
  | gueterUndHubtisch
  /-- Kleingüteraufzüge. -/
  | kleinGueter
  /-- Aufzüge innerhalb einer Nutzungseinheit (Lesart 3: nicht eindeutig zugeordnet). -/
  | innerhalbNutzungseinheit
  deriving DecidableEq, Repr

/-- Prüfintervall in Monaten nach § 11 Abs 2. `none`: der Text ordnet die Anlage nicht eindeutig zu (Lesart 3). -/
def intervall : Anlage → Option Nat
  | .personenMitEinemTragmittel => some 6
  | .personenSonstigOderFahrtreppe => some 12
  | .gueterUndHubtisch => some 24
  | .kleinGueter => some 36
  | .innerhalbNutzungseinheit => none

/-- Überschreitung der Frist: höchstens 3 Monate (§ 11 Abs 2 Satz 2). -/
def toleranzMonate : Nat := 3

/-- Stichtag der nächsten Überprüfung: vom Stichtag der vorigen Fälligkeit aus, nicht vom Tag der Überprüfung
    (§ 11 Abs 2 letzter Satz: „Der Stichtag … bleibt … unberührt“). -/
def naechsterStichtag (faelligkeit : Datum) (n : Nat) : Datum :=
  faelligkeit.plusMonate n

/-- Eine Überprüfung am Tag `tag` ist rechtzeitig, wenn sie spätestens am Ende der Toleranz liegt
    (Lesart 2). -/
def rechtzeitig (faelligkeit tag : Datum) : Bool :=
  tag.le (faelligkeit.plusMonate toleranzMonate)

/-! ## Beispiele und Sätze -/

/-- Grenze der Toleranz (Lesart 2): Fälligkeit 15. Jänner 2026, Überprüfung am 15. April 2026 noch rechtzeitig,
    am 16. April nicht mehr. -/
example : rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true := by decide
example : rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by decide

/-- Klemmregel der Toleranz: Fälligkeit 31. August 2026, Toleranz bis 30. November 2026 (nicht 1. Dezember). -/
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = true := by decide
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = false := by decide

/-- Folgestichtag bleibt bei später Überprüfung unberührt: Fälligkeit 15. Jänner 2026, Anlage mit 6 Monaten,
    die Überprüfung am 16. April 2026 (verspätet) ändert den Stichtag 15. Juli 2026 nicht. -/
example : naechsterStichtag ⟨2026, 1, 15⟩ 6 = ⟨2026, 7, 15⟩ := by decide

/-- Die Intervalle der Aufzählung in § 11 Abs 2 (je Gruppe ein Wert; die Zuordnung selbst ist der Wortlaut). -/
example : intervall .personenMitEinemTragmittel = some 6 := by decide
example : intervall .personenSonstigOderFahrtreppe = some 12 := by decide
example : intervall .gueterUndHubtisch = some 24 := by decide
example : intervall .kleinGueter = some 36 := by decide

/-- Lesart 3 bleibt offen: kein Intervall für Aufzüge innerhalb einer Nutzungseinheit. -/
example : intervall .innerhalbNutzungseinheit = none := by decide

end AustrianLawLean.WrAufzG.Pruefung
