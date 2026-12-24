import AustrianLawLean.IO.RechtsstreitVerjaehrung
import AustrianLawLean.IO.WirkungEroeffnung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Anmeldung der Forderungen (§§ 95a, 102 bis 104, 106, 107, 113a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 95a (`NOR40239157`), § 102 (`NOR40236950`), § 103 (`NOR40236951`), § 104 (`NOR40236952`), § 106 (`NOR40236954`), § 107 (`NOR40236955`), § 113a (`NOR40131987`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 197 (`NOR40236982`), § 273 (`NOR40118062`), § 278 (`NOR40194075`), § 284 (`NOR40239158`).

* **§ 102:** Insolvenzgläubiger haben ihre Forderungen im Verfahren geltend zu machen, „auch wenn darüber ein Rechtsstreit anhängig ist“.
* **§ 103 Abs 1:** Anzugeben sind Betrag, „die Tatsachen, auf die sie sich gründet“, und die Rangordnung; Beweismittel sind zu bezeichnen. Das Formblatt „soll“ verwendet werden; ohne Formblatt „muss“ die Anmeldung „die darin genannten Angaben enthalten“.
* **§ 103 Abs 2 bis 5:** Bei einem Rechtsstreit Gericht und Aktenzeichen; bei einem Pfand Gegenstand und voraussichtliche Deckung; „auch“ Eigentumsvorbehalt und Aufrechnung. E-Mail-Adresse und Bankverbindung „soll“ der Gläubiger angeben.
* **§ 104:** Anmeldung „beim Insolvenzgericht schriftlich oder mündlich zu Protokoll“; „Schriftliche, nicht elektronisch eingebrachte Anmeldungen sind in doppelter Ausfertigung zu überreichen“.
* **§ 106:** „Solange die Prüfungsverhandlung nicht abgeschlossen ist“, kann der Gläubiger einen anderen Rang verlangen. Andere Änderungen sind zuzulassen, „wenn dadurch keine Erschwerung der Prüfungsverhandlung eintritt“.
* **§ 107 Abs 1:** Verspätete Anmeldungen, die in der allgemeinen Prüfungstagsatzung nicht verhandelt sind, bekommen eine besondere. „Forderungen, die später als 14 Tage vor der Tagsatzung zur Prüfung der Schlußrechnung angemeldet werden, sind nicht zu beachten.“
* **§ 107 Abs 2:** Wer die Frist versäumt hat, zahlt dem Verwalter „50 Euro zuzüglich Umsatzsteuer“, „es sei denn, eine frühere Anmeldung war dem Gläubiger nicht möglich“. Das muss er „in der Anmeldung“ behaupten und „spätestens in der nachträglichen Prüfungstagsatzung“ bescheinigen.
* **§ 113a:** Rechte am Arbeitseinkommen (Pfändung, Abtretung) sind beim Insolvenzgericht geltend zu machen. Sie „erlöschen, wenn sie nicht bis zur Abstimmung über einen Zahlungsplan geltend gemacht worden sind“.
* **§ 95a:** Ein Kurator zur Geltendmachung von Forderungen meldet sie an; die Gläubiger können es auch selbst. In der Versammlung stimmt er nur nach § 93 Abs 2 mit, außer es geht nur um die Vermögensstücke, die „der von ihm vertretenen Gläubiger gewidmet“ sind.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 102 2/25, § 103 3/23, § 104 0/16, § 106 0/8, § 107 1/16, § 113a 0/4, § 95a 0 zur IO; VwGH: § 113a 2 zur IO (nicht ausgewertet), sonst 0; VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 45/08p, 8 Ob 72/01y, 8 Ob 125/99m, 8 Ob 69/03k, 8 Ob 30/06d, 8 Ob 173/02b, 8 Ob 103/10w, 8 Ob 4/04b, 8 Ob 31/07b, 8 Ob 13/09h, 10 ObS 59/22g, OLG Wien 6 R 69/25y.

* **OGH RS0121634** (zur KO, zuletzt 2021): Nur Insolvenzforderungen, »nicht aber Aussonderungsansprüche« können angemeldet werden. **RS0064792** (zur KO, zuletzt 2004): Masseforderungen »unterliegen keiner Anmeldungspflicht«. **9 ObA 50/12m, RS0128386** (2012): Eine irrtümlich angemeldete Masseforderung bleibt eine.
* **OGH RS0064818, RS0064204** (zur KO, zuletzt 2025): Wer ein Pfand hat, darf den vollen Betrag anmelden. **RS0064814** (zur KO, zuletzt 2002): Eine unvollständige Anmeldung kostet nicht das Pfand.
* **OGH 8 Ob 103/10w, RS0065449** (zur KO, zuletzt 2016): Die Anmeldung soll ermöglichen, sich »sachgemäß über den Bestand der angemeldeten Forderungen zu unterrichten«. Eine rechtliche Einordnung ist nicht nötig. **8 Ob 173/02b, RS0117786** (zur KO, zuletzt 2011): Beilagen helfen, wenn sie den einzelnen Posten »zuordenbar« sind.
* **OGH 8 Ob 125/99m, RS0112864** (zur KO, 1999): Verspätete Anmeldungen sind »gültig und wirksam«. **8 Ob 45/08p, RS0123469** (zur KO, 2008): Die 14 Tage sind eine »absolute Sperrfrist«; es zählt das Einlangen beim Gericht. Eine spätere Anmeldung wird nicht zurückgewiesen, sondern nur zum Akt genommen (auch 8 Ob 69/03k, RS0117906).
* **OGH 8 Ob 72/01y, RS0114996** (zur KO, zuletzt 2008): Die Sperre setzt voraus, dass die Tagsatzung zur Prüfung der Schlussrechnung »angeordnet und öffentlich bekanntgemacht wird«. Nach 8 Ob 45/08p muss sie auch wirklich stattfinden.
* **OGH 8 Ob 45/08p, RS0123466** (zur KO, 2008): Für den Zahlungsplan genügt es, wenn die Anmeldung »noch vor Abstimmung« beim Gericht einlangt, auch innerhalb der Sperrfrist.
* **OGH 8 Ob 154/03k, RS0118707** (zur KO, zuletzt 2004): Spätestens mit Rechtskraft der Aufhebung ist keine Anmeldung mehr möglich. **RS0065478** (zur KO, zuletzt 2011): Eine zurückgezogene Anmeldung kann neu eingebracht werden; das Zurückziehen ist kein Verzicht auf den Anspruch.
* **OLG Wien 6 R 69/25y** (2025): Vom Ersatz der 50 Euro ist nur befreit, wer »infolge nicht in ihrer Person liegender Gründe« nicht früher anmelden konnte; etwa bei aufwendiger Berechnung, fehlenden Unterlagen oder späterer Entstehung oder Fälligkeit.
* **OGH 8 Ob 107/06b, 8 Ob 31/07b, 8 Ob 13/09h** (zur KO, zuletzt 2009): Ob Rechte nach § 113a erloschen sind, ist »ausschließlich im Zivilprozess zu entscheiden«, nicht vom Insolvenzgericht. Die ältere Entscheidung 8 Ob 4/04b (RS0118749) ist überholt.
* **OGH 10 ObS 59/22g, RS0127355** (zuletzt 2023): Für eine Aufrechnung gegen den unpfändbaren Teil der Pension braucht es keine Anzeige nach § 113a.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP zu § 103: ‚Der Gläubiger muss das Formular aber nicht verwenden.‘ Beweismittel sind ‚nur zu bezeichnen. Sie müssen nicht vorgelegt werden.‘ ‚Die Forderung ist in deutscher Sprache anzumelden.‘ ErläutRV 988 BlgNR XXI. GP zu § 113a: Die Meldung soll ‚einen möglichst vollständigen Überblick über das vom Schuldner verfügbare Einkommen‘ geben, damit die Quote im Zahlungsplan stimmt.

## Befunde

* **Eine versäumte Anmeldefrist ist kein Verlust** (`io_anmeldung_verspaetet`), sie kostet meist 50 Euro plus Umsatzsteuer. Verloren ist die Teilnahme erst kurz vor dem Ende des Verfahrens.
* **Wer den Lohn des Schuldners gepfändet oder abgetreten bekommen hat, muss das eigens melden** (`io_lohnpfand_erloschen`), sonst ist das Recht mit der Abstimmung über den Zahlungsplan weg. Wer nur die Forderung anmeldet, muss das Recht am Lohn dabei auch nennen.
* **Auch eine verspätete Anmeldung hält die Verjährung auf** (`io_anmeldung_verjaehrung`), wenn sie vor deren Ende beim Gericht ist (§ 9).
* **Auch wer schon klagt, muss anmelden** (`io_anmeldung_noetig`).
* **Den Grund für die Verspätung muss man schon in der Anmeldung nennen** (`io_anmeldung_kosten`); später hilft er nicht mehr.

## Auslegung

* **„später als 14 Tage vor“** (§ 107 Abs 1): Langt die Anmeldung genau am 14. Tag vor der Tagsatzung ein, ist sie noch zu beachten (RS0112865: »zumindest 14 Tage vor«).
* **Beiseite gelegte Anmeldung:** Wird die Tagsatzung zur Schlussrechnung verschoben, rechnet das Modell mit dem Tag, an dem sie wirklich stattfindet (8 Ob 45/08p).
* **Anmeldung am Tag der Abstimmung** (§§ 113a, 197): Es kommt darauf an, was zuerst war; am gleichen Tag ist das Ergebnis `offen`.
* **Grund in der Person des Gläubigers** (§ 107 Abs 2): OLG Wien 6 R 69/25y lässt nur Gründe gelten, die nicht in der Person liegen. Daraus folgt, dass etwa eine schwere Krankheit nicht befreit; über diesen Fall hat das Gericht aber nicht entschieden. Eine Aussage des OGH ist nicht gefunden.
* **Andere Änderungen nach dem Ende der Prüfungsverhandlung** (§ 106 Abs 2): im Modell nicht mehr möglich; es bleibt eine neue Anmeldung. Das ist eine Folgerung: § 106 Abs 2 stellt auf die Prüfungsverhandlung ab, und RS0065456 (zur KO, 1964) erwähnt nur nebenbei, dass Änderungen bei dieser Verhandlung noch möglich sind. Einschränken und zurückziehen geht immer (RS0065502, zur KO, 1956).
* **Reine Absonderungsrechte** ohne eigene Forderung gegen den Schuldner müssen außer nach § 113a nicht angemeldet werden; das sagt § 102 nicht ausdrücklich.
* **Abgetretener Lohn:** § 113a nennt auch Aussonderungsberechtigte. Wer den Lohn nicht als Sicherheit, sondern endgültig erworben hat, muss ihn deshalb ebenfalls melden.
* **Kurator** (§ 95a Abs 2): „vorzugsweise“ Befriedigung ist als volles Stimmrecht in diesen Angelegenheiten gelesen.

## Zeitlicher Bereich

* § 103 Abs 4 (Eigentumsvorbehalt, Aufrechnung), Abs 5 und das Formblatt gelten für Verfahren, die nach dem 25. Juni 2017 eröffnet sind (§ 278 Abs 1).
* §§ 102, 103 und 113a gelten so für Verfahren, die nach dem 30. Juni 2010 eröffnet sind (§ 273 Abs 1); für frühere antworten `pflichtangaben` und `lohnrechtNach113aErloschen` mit `none`, `anzumelden` kennt diesen Stichtag nicht. § 107 galt im Kern schon seit 1997.
* § 95a gilt für Verfahren, die nach dem 7. Juli 2022 eröffnet sind (§ 284).
* Wiederaufgenommene Verfahren (§ 158 Abs 2) zählen nach dem Tag der Wiederaufnahme; diesen Tag muss einsetzen, wer rechnet.

## Nicht modelliert

* Anmeldung im Schuldenregulierungsverfahren nach dem Zahlungsplan (§ 197), nachrangige Forderungen (§ 57a, in `IO.Insolvenzforderungen`), Ende eines rechtzeitig gemeldeten Rechts am Lohn nach zwei Jahren oder, bei einer Exekution, schon nach ein bis zwei Monaten (§ 12a, in `IO.Absonderung`), Anmeldung ausländischer Gläubiger (Art 53 ff EuInsVO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95a, 102 bis 104, 106, 107, 113a IO (Forderungsanmeldung: Inhalt, Form, Änderung, Verspätung, Kosten, Lohnpfand, Kurator), OGH 8 Ob 45/08p, 8 Ob 72/01y, 8 Ob 13/09h, OLG Wien 6 R 69/25y | `io_anmeldung_noetig`, `io_anmeldung_inhalt`, `io_anmeldung_ausfertigungen`, `io_anmeldung_aenderung`, `io_anmeldung_verspaetet`, `io_anmeldung_verjaehrung`, `io_anmeldung_zahlungsplan`, `io_anmeldung_kosten`, `io_lohnpfand_erloschen`, `io_kurator_stimmrecht`

namespace AustrianLawLean.IO.Forderungsanmeldung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wer anmelden muss und was (§§ 102, 103) -/

/-- Was jemand vom Schuldner oder aus der Masse will. -/
inductive Anspruch where
  /-- Eine Insolvenzforderung, auch wenn darüber schon geklagt ist. -/
  | insolvenzforderung
  /-- Eine Masseforderung. -/
  | masseforderung
  /-- Herausgabe einer eigenen Sache oder ein eigenes Recht. `arbeitseinkommen`: Es geht um Lohn oder Pension des Schuldners. -/
  | aussonderung (arbeitseinkommen : Bool)
  /-- Nur das Pfand, ohne Forderung gegen den Schuldner. `arbeitseinkommen`: am Lohn oder an der Pension. -/
  | absonderung (arbeitseinkommen : Bool)
  deriving DecidableEq, Repr

/-- § 102 und § 113a Abs 1: Muss das im Insolvenzverfahren angemeldet werden, um berücksichtigt zu werden?
    * @key p102/t1
    * @key p113a/abs1/satz1
    * @nicht-modelliert p113a/abs1/satz2: Inhalt der Meldung, ähnlich wie nach § 103 Abs 1.
    * @nicht-modelliert p113a/abs1/satz3: § 103 Abs 2 und § 104 Abs 3 bis 5 gelten sinngemäß. -/
def anzumelden : Anspruch → Ausgang
  | .insolvenzforderung | .aussonderung true | .absonderung true => .besteht
  | .masseforderung | .aussonderung false | .absonderung false => .ausgeschlossen

/-- Insolvenzforderungen immer; Pfandrechte und eigene Rechte nur, wenn sie das Arbeitseinkommen betreffen. -/
theorem io_anmeldung_noetig :
    anzumelden .insolvenzforderung = .besteht ∧ anzumelden .masseforderung = .ausgeschlossen ∧ anzumelden (.aussonderung false) = .ausgeschlossen ∧ anzumelden (.aussonderung true) = .besteht ∧ anzumelden (.absonderung true) = .besteht ∧ anzumelden (.absonderung false) = .ausgeschlossen := by
  decide

/-- Angaben in der Anmeldung. -/
inductive Angabe where
  /-- Betrag der Forderung. -/
  | betrag
  /-- Tatsachen, auf die sie sich gründet. -/
  | tatsachen
  /-- Rangordnung. -/
  | rang
  /-- Beweismittel, die es gibt. -/
  | beweismittel
  /-- Prozessgericht und Aktenzeichen. -/
  | aktenzeichen
  /-- Gegenstand des Pfandes und voraussichtliche Deckung. -/
  | pfandUndDeckung
  /-- Ob es einen Eigentumsvorbehalt gibt und woran. -/
  | eigentumsvorbehalt
  /-- Ob aufgerechnet wird und mit welchen Beträgen. -/
  | aufrechnung
  deriving DecidableEq, Repr

/-- § 103: Welche Angaben muss die Anmeldung enthalten? `rechtsstreit`: Darüber ist ein Prozess anhängig. `pfand`: Der Gläubiger hat auch ein Absonderungsrecht. `none`: Eröffnung vor dem 1. Juli 2010. E-Mail-Adresse und Bankverbindung „soll“ er angeben; sie fehlen in der Liste.
    * @key p103/abs1/satz1
    * @key p103/abs2
    * @key p103/abs3
    * @key p103/abs4
    * @nicht-modelliert p103/abs5: E-Mail-Adresse und Bankverbindung „soll“ der Gläubiger angeben; keine Pflichtangabe.
    * @nicht-modelliert p103/abs1/satz2: Formblatt auf der Website der Justiz.
    * @nicht-modelliert p103/abs1/satz3: Weitere Angaben, die nur das Formblatt nennt. -/
def pflichtangaben (eroeffnung : Datum) (rechtsstreit pfand : Bool) : Option (List Angabe) :=
  if Datum.lt eroeffnung ⟨2010, 7, 1⟩ then none
  else some ([.betrag, .tatsachen, .rang, .beweismittel] ++ (if rechtsstreit then [.aktenzeichen] else []) ++ (if pfand then [.pfandUndDeckung] else []) ++ (if Datum.lt eroeffnung ⟨2017, 6, 26⟩ then [] else [.eigentumsvorbehalt, .aufrechnung]))

/-- § 103: Was fehlt in dieser Anmeldung? -/
def fehlend (eroeffnung : Datum) (rechtsstreit pfand : Bool) (enthalten : List Angabe) : Option (List Angabe) := (pflichtangaben eroeffnung rechtsstreit pfand).map fun l => l.filter fun a => !enthalten.contains a

/-- Eigentumsvorbehalt und Aufrechnung erst für Verfahren ab 26. Juni 2017. -/
theorem io_anmeldung_inhalt :
    pflichtangaben ⟨2027, 3, 1⟩ false false = some [.betrag, .tatsachen, .rang, .beweismittel, .eigentumsvorbehalt, .aufrechnung] ∧ pflichtangaben ⟨2027, 3, 1⟩ true true = some [.betrag, .tatsachen, .rang, .beweismittel, .aktenzeichen, .pfandUndDeckung, .eigentumsvorbehalt, .aufrechnung] ∧
    pflichtangaben ⟨2017, 6, 25⟩ false false = some [.betrag, .tatsachen, .rang, .beweismittel] ∧ pflichtangaben ⟨2017, 6, 26⟩ false false = some [.betrag, .tatsachen, .rang, .beweismittel, .eigentumsvorbehalt, .aufrechnung] ∧ pflichtangaben ⟨2010, 6, 30⟩ false false = none ∧ pflichtangaben ⟨2010, 7, 1⟩ true false = some [.betrag, .tatsachen, .rang, .beweismittel, .aktenzeichen] ∧
    fehlend ⟨2027, 3, 1⟩ false true [.betrag, .rang, .beweismittel, .eigentumsvorbehalt, .aufrechnung] = some [.tatsachen, .pfandUndDeckung] := by
  decide

/-! ## Form (§ 104) -/

/-- Wie angemeldet wird. -/
inductive Form where
  /-- Auf Papier. -/
  | papier
  /-- Elektronisch. -/
  | elektronisch
  /-- Mündlich beim Gericht, das ein Protokoll aufnimmt. -/
  | protokoll
  deriving DecidableEq, Repr

/-- § 104 Abs 1 und 3: Wie viele Ausfertigungen gibt der Gläubiger ab?
    * @key p104/abs1/satz1
    * @key p104/abs3/satz1
    * @nicht-modelliert p104/abs1/satz2: Antrag auf Insolvenz-Entgelt beilegen.
    * @nicht-modelliert p104/abs1/satz3: Weiterleitung an die IEF-Service GmbH.
    * @nicht-modelliert p104/abs2: Anmeldung gegen Personengesellschaft und Gesellschafter in einem.
    * @nicht-modelliert p104/abs3/satz2: Abschrift der Beilagen in Urschrift.
    * @nicht-modelliert p104/abs4: Zustellung an den Verwalter.
    * @nicht-modelliert p104/abs5: Einsicht der Beteiligten.
    * @nicht-modelliert p104/abs6: Verzeichnis des Verwalters. -/
def ausfertigungen : Form → Nat
  | .papier => 2
  | .elektronisch => 1
  | .protokoll => 0

/-- Zwei auf Papier, eine elektronisch, keine bei Protokoll. -/
theorem io_anmeldung_ausfertigungen : ausfertigungen .papier = 2 ∧ ausfertigungen .elektronisch = 1 ∧ ausfertigungen .protokoll = 0 := by
  decide

/-! ## Änderung (§ 106) -/

/-- Was der Gläubiger an seiner Anmeldung ändern will. -/
inductive Aenderung where
  /-- Einen anderen Rang verlangen. -/
  | rang
  /-- Ausdehnen oder sonst ändern. `erschwert`: Das erschwert die Prüfungsverhandlung. -/
  | andere (erschwert : Wertung)
  /-- Einschränken oder zurückziehen. -/
  | zurueckziehen
  deriving DecidableEq, Repr

/-- § 106: Ist die Änderung zuzulassen? `abgeschlossen`: Die Prüfungsverhandlung ist zu Ende.
    * @key p106/abs1
    * @key p106/abs2 -/
def aenderbar (abgeschlossen : Bool) : Aenderung → Ausgang
  | .zurueckziehen => .besteht
  | .rang => if abgeschlossen then .ausgeschlossen else .besteht
  | .andere erschwert => if abgeschlossen then .ausgeschlossen else match erschwert with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- Rang bis zum Ende der Verhandlung, anderes nur ohne Erschwerung, zurückziehen immer. -/
theorem io_anmeldung_aenderung :
    aenderbar false .rang = .besteht ∧ aenderbar true .rang = .ausgeschlossen ∧ aenderbar false (.andere .nein) = .besteht ∧ aenderbar false (.andere .ja) = .ausgeschlossen ∧ aenderbar false (.andere .offen) = .offen ∧ aenderbar true (.andere .nein) = .ausgeschlossen ∧ aenderbar true .zurueckziehen = .besteht ∧ aenderbar false .zurueckziehen = .besteht := by
  decide

/-! ## Verspätete Anmeldung (§ 107) -/

/-- Stand des Verfahrens für eine Anmeldung. Keine Voreinstellung. -/
structure Verfahrensstand where
  /-- Letzter Tag der Anmeldungsfrist. -/
  anmeldungsfrist : Datum
  /-- Tag, an dem die Tagsatzung zur Prüfung der Schlussrechnung stattfindet; `none`, wenn sie noch nicht als solche öffentlich bekannt gemacht ist. -/
  schlussrechnung : Option Datum
  /-- Tag, an dem die Aufhebung des Verfahrens rechtskräftig wurde. -/
  aufgehoben : Option Datum
  deriving DecidableEq, Repr

/-- Was mit einer Anmeldung geschieht. -/
inductive Behandlung where
  /-- Rechtzeitig: Prüfung in der allgemeinen Prüfungstagsatzung. -/
  | allgemeinePruefung
  /-- Verspätet, aber noch in der allgemeinen Prüfungstagsatzung verhandelt. -/
  | nochEinbezogen
  /-- Verspätet: besondere Prüfungstagsatzung. -/
  | besonderePruefung
  /-- Nicht zu beachten; sie kommt nur zum Akt. -/
  | nichtBeachten
  /-- Das Verfahren ist zu Ende. -/
  | verfahrenBeendet
  deriving DecidableEq, Repr

/-- § 107 Abs 1 und § 106 Abs 3: Wie wird eine Anmeldung behandelt, die an diesem Tag beim Gericht einlangt? `einbezogen`: Sie wurde in der allgemeinen Prüfungstagsatzung verhandelt.
    * @key p106/abs3
    * @key p107/abs1/satz1
    * @key p107/abs1/satz3
    * @nicht-modelliert p107/abs1/satz2: Verwalter und Schuldner müssen auch zur besonderen Prüfungstagsatzung kommen.
    * @nicht-modelliert p107/abs2/satz1: Ladung zur besonderen Prüfungstagsatzung.
    * @nicht-modelliert p107/abs3: Wer später geprüft wird, kann frühere Forderungen nicht bestreiten; gerechnet in `IO.Forderungspruefung.kannBestreiten`. -/
def behandlung (v : Verfahrensstand) (eingelangt : Datum) (einbezogen : Bool) : Behandlung :=
  if v.aufgehoben.any fun a => Datum.le a eingelangt then .verfahrenBeendet
  else if v.schlussrechnung.any fun s => Datum.lt s (eingelangt.plusTage 14) then .nichtBeachten
  else if Datum.le eingelangt v.anmeldungsfrist then .allgemeinePruefung
  else if einbezogen then .nochEinbezogen else .besonderePruefung

/-- Anmeldungsfrist bis 1. April 2027, Schlussrechnungstagsatzung am 20. Oktober 2027: Am 6. Oktober geht es noch, am 7. Oktober nicht mehr. Ohne bekannt gemachte Tagsatzung gibt es keine Sperre. -/
theorem io_anmeldung_verspaetet :
    let v : Verfahrensstand := ⟨⟨2027, 4, 1⟩, some ⟨2027, 10, 20⟩, some ⟨2027, 12, 1⟩⟩
    behandlung v ⟨2027, 4, 1⟩ false = .allgemeinePruefung ∧ behandlung v ⟨2027, 4, 2⟩ true = .nochEinbezogen ∧ behandlung v ⟨2027, 4, 2⟩ false = .besonderePruefung ∧ behandlung v ⟨2027, 10, 6⟩ false = .besonderePruefung ∧ behandlung v ⟨2027, 10, 7⟩ false = .nichtBeachten ∧ behandlung v ⟨2027, 11, 30⟩ false = .nichtBeachten ∧ behandlung v ⟨2027, 12, 1⟩ false = .verfahrenBeendet ∧
    behandlung { v with schlussrechnung := none } ⟨2027, 10, 7⟩ false = .besonderePruefung := by
  decide

/-- § 9 Abs 1 mit § 107: Die Forderung verjährt am 1. Juni 2027. Eine verspätete Anmeldung an diesem Tag unterbricht noch, wenn sie später festgestellt wird; am Tag danach ist es zu spät, obwohl sie im Verfahren noch geprüft wird. -/
theorem io_anmeldung_verjaehrung :
    let v : Verfahrensstand := ⟨⟨2027, 4, 1⟩, none, none⟩
    behandlung v ⟨2027, 6, 1⟩ false = .besonderePruefung ∧ RechtsstreitVerjaehrung.verjaehrung ⟨2027, 6, 1⟩ 3 (.unbestritten ⟨2027, 6, 1⟩ none) = .unterbrochen ∧ behandlung v ⟨2027, 6, 2⟩ false = .besonderePruefung ∧ RechtsstreitVerjaehrung.verjaehrung ⟨2027, 6, 1⟩ 3 (.unbestritten ⟨2027, 6, 2⟩ none) = .endetAm ⟨2027, 6, 1⟩ := by
  decide +kernel

/-- Lag ein Ereignis vor der Abstimmung über den Zahlungsplan? Am gleichen Tag kommt es auf die Reihenfolge an. -/
def vorAbstimmung (abstimmung tag : Datum) : Wertung := if Datum.lt tag abstimmung then .ja else if tag = abstimmung then .offen else .nein

/-- 8 Ob 45/08p (zu § 197 Abs 1): Auch eine Anmeldung, die nach § 107 nicht zu beachten ist, zählt für den Zahlungsplan, wenn sie vor der Abstimmung einlangt. -/
theorem io_anmeldung_zahlungsplan :
    behandlung ⟨⟨2027, 4, 1⟩, some ⟨2027, 10, 20⟩, none⟩ ⟨2027, 10, 15⟩ false = .nichtBeachten ∧ vorAbstimmung ⟨2027, 10, 20⟩ ⟨2027, 10, 15⟩ = .ja ∧ vorAbstimmung ⟨2027, 10, 20⟩ ⟨2027, 10, 20⟩ = .offen ∧ vorAbstimmung ⟨2027, 10, 20⟩ ⟨2027, 10, 21⟩ = .nein := by
  decide

/-- § 107 Abs 2 Satz 2 und 3: Muss der Gläubiger dem Verwalter 50 Euro zuzüglich Umsatzsteuer ersetzen? `unmoeglich`: Aus Gründen, die nicht in seiner Person liegen, konnte er nicht früher anmelden. `behauptet`: Er hat das schon in der Anmeldung gesagt. `bescheinigt`: Er hat es spätestens in der besonderen Prüfungstagsatzung bescheinigt.
    * @key p107/abs2/satz2
    * @key p107/abs2/satz3 -/
def kostenersatz (b : Behandlung) (unmoeglich : Wertung) (behauptet bescheinigt : Bool) : Ausgang :=
  if b ≠ .besonderePruefung then .nichtGeregelt
  else if !(behauptet && bescheinigt) then .besteht
  else match unmoeglich with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- § 107 Abs 2 Satz 2: Der Betrag ohne Umsatzsteuer, in Cent.
    * @key p107/abs2/satz2 -/
def ersatzNettoCent : Nat := 5000

/-- Befreit ist nur, wer den Grund rechtzeitig nennt und bescheinigt. Ohne besondere Prüfungstagsatzung gibt es keinen Ersatz. -/
theorem io_anmeldung_kosten :
    let k := kostenersatz .besonderePruefung
    k .ja true true = .ausgeschlossen ∧ k .ja false true = .besteht ∧ k .ja true false = .besteht ∧ k .nein true true = .besteht ∧ k .offen true true = .offen ∧ kostenersatz .nochEinbezogen .nein false false = .nichtGeregelt ∧ kostenersatz .allgemeinePruefung .nein false false = .nichtGeregelt ∧ ersatzNettoCent = 5000 := by
  decide

/-! ## Rechte am Arbeitseinkommen (§ 113a) -/

/-- § 113a Abs 2: Ist das Pfand oder die Abtretung am Arbeitseinkommen erloschen, weil es nicht vor der Abstimmung über den Zahlungsplan gemeldet wurde? `nein` heißt nur, dass § 113a es nicht erlöschen lässt; ob es nach § 12a schon früher geendet hat, rechnet `IO.Absonderung` (`endeAbtretung`, `endePfaendungOderVerwaltung`). `gemeldet`: Tag, an dem das Recht beim Insolvenzgericht geltend gemacht wurde. `abstimmung`: Tag der Abstimmung über den Zahlungsplan. `none` als Ergebnis: Eröffnung vor dem 1. Juli 2010.
    * @key p113a/abs2/satz1
    * @nicht-modelliert p113a/abs2/satz2: Kosten, wenn die Zahlungsplantagsatzung deshalb verschoben werden muss (wie § 107 Abs 2). -/
def lohnrechtNach113aErloschen (eroeffnung : Datum) (gemeldet abstimmung : Option Datum) : Option Wertung :=
  if Datum.lt eroeffnung ⟨2010, 7, 1⟩ then none else match abstimmung, gemeldet with
    | none, _ => some .nein
    | some _, none => some .ja
    | some a, some g => some (vorAbstimmung a g).nicht

/-- Ohne Abstimmung erlischt nach § 113a nichts. Wer erst danach meldet oder gar nicht, verliert das Recht. -/
theorem io_lohnpfand_erloschen :
    let l := lohnrechtNach113aErloschen ⟨2027, 3, 1⟩
    l none none = some .nein ∧ l none (some ⟨2027, 6, 1⟩) = some .ja ∧ l (some ⟨2027, 5, 31⟩) (some ⟨2027, 6, 1⟩) = some .nein ∧ l (some ⟨2027, 6, 1⟩) (some ⟨2027, 6, 1⟩) = some .offen ∧ l (some ⟨2027, 6, 2⟩) (some ⟨2027, 6, 1⟩) = some .ja ∧
    lohnrechtNach113aErloschen ⟨2010, 6, 30⟩ none (some ⟨2010, 9, 1⟩) = none ∧ lohnrechtNach113aErloschen ⟨2010, 7, 1⟩ none (some ⟨2010, 9, 1⟩) = some .ja := by
  decide

/-! ## Kurator (§ 95a) -/

/-- Wie der Kurator in der Gläubigerversammlung mitstimmt. -/
inductive Stimme where
  /-- Wie andere Gläubiger mit der ganzen Forderung. -/
  | voll
  /-- Nur auf Begehren und nur mit dem Ausfall (§ 93 Abs 2). -/
  | nurAusfall
  deriving DecidableEq, Repr

/-- § 95a Abs 2: `nurGewidmet`: Es geht nur um die Vermögensstücke, aus denen die vertretenen Gläubiger bevorzugt befriedigt werden. `none`: Eröffnung vor dem 8. Juli 2022.
    * @key p95a/abs2
    * @nicht-modelliert p95a/abs1: Ermittlung und Anmeldung durch den Kurator; die Gläubiger können weiter selbst anmelden.
    * @nicht-modelliert p95a/abs3: Auslagen und Vergütung. -/
def kuratorStimme (eroeffnung : Datum) (nurGewidmet : Bool) : Option Stimme :=
  if Datum.lt eroeffnung ⟨2022, 7, 8⟩ then none else some (if nurGewidmet then .voll else .nurAusfall)

/-- In eigenen Angelegenheiten voll, sonst nur mit dem Ausfall. -/
theorem io_kurator_stimmrecht :
    kuratorStimme ⟨2027, 3, 1⟩ true = some .voll ∧ kuratorStimme ⟨2027, 3, 1⟩ false = some .nurAusfall ∧ kuratorStimme ⟨2022, 7, 7⟩ true = none ∧ kuratorStimme ⟨2022, 7, 8⟩ true = some .voll := by
  decide

end AustrianLawLean.IO.Forderungsanmeldung
