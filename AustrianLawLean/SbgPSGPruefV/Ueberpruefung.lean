import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Überprüfung von Pflanzenschutzgeräten (Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016 (Gesetzesnummer `20001054`),
§ 2 (`LSB40018990`), § 4 (`LSB40018992`), § 6 (`LSB40025476`, seit 22. Dezember 2021; davor `LSB40018994`), § 7 (`LSB40018995`),
§ 8 (`LSB40018996`), § 1 (`LSB40018989`), § 13 (`LSB40025479`, seit 22. Dezember 2021; davor `LSB40019001`). Inkrafttreten § 13 Abs 1: 25. November 2016.
Gelesen wurden auch die frühere Fassung von § 6 (`LSB40018994`) und von § 13 (`LSB40019001`): § 6 Abs 6 Z 1 und § 13 Abs 3 lauten
dort gleich.

Zitate (wörtlich):
* **§ 2 Abs 2:** „Überprüfungspflichtige Pflanzenschutzgeräte gemäß § 3 Abs 1 dürfen ab 27. November 2016 nur eingesetzt werden, wenn“
  und Z 3: „es sich um neue Pflanzenschutzgeräte handelt, deren Kauf vor nicht mehr als fünf Jahren durch von dem Verkäufer bzw
  der Verkäuferin ausgestellte Belege (Kaufvertrag, Rechnung) nachgewiesen werden kann.“
* **§ 4 Abs 1:** „… gilt vorbehaltlich Abs 3 für einen Zeitraum von drei Jahren ab dem Tag der Überprüfung als funktionstüchtig
  (Überprüfungsintervall).“
* **§ 4 Abs 2:** „Wird eine weitere Überprüfung innerhalb von vier Monaten vor dem Ende des laufenden Überprüfungsintervalls
  durchgeführt, beginnt das nächste Überprüfungsintervall abweichend von Abs 1 erst mit dem Ende des laufenden Überprüfungsintervalls.“
* **§ 6 Abs 6 Z 1:** „mit Ablauf des zweiten Kalendermonats, der auf den in ihr als Ende des Überprüfungsintervalls kenntlich
  gemachten Monat folgt,“
* **§ 7 Abs 1 letzter Satz:** „Ihre Gültigkeit endet aber jedenfalls spätestens mit Ablauf des zweiten Kalendermonats, der auf das
  sich aus der Urkunde oder aus der Plakette ergebende Ende des in den zugrundeliegenden Rechtsvorschriften festgelegten Zeitraumes
  für die regelmäßig wiederkehrenden Überprüfungen folgt.“
* **§ 8 Abs 2:** „… eine Bestätigung der Höheren Bundeslehr- und Forschungsanstalt … beizubringen, die zum Zeitpunkt der
  Antragstellung nicht älter als sechs Monate sein darf.“
* **§ 13 Abs 3 Satz 1:** „Überprüfungen von Pflanzenschutzgeräten, die bis spätestens 31. März 2017 von einer Werkstätte bereits vor
  der Rechtskraft ihrer Autorisierung durchgeführt wurden, gelten ab der Rechtskraft der Autorisierung als Überprüfungen im Sinne
  dieser Verordnung, wenn die autorisierte Werkstätte bestätigt, …“
* **§ 13 Abs 3 Satz 4:** „Das Überprüfungsintervall gemäß § 4 Abs 1 beginnt mit dem Tag der Durchführung der Überprüfung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gerechnet wird für Tage ab dem 27. November 2016 (§ 2 Abs 2). Für Tage davor gibt die Verordnung keine Einsatzpflicht; die
Funktionen geben dort `none` (‚nicht geregelt‘).

## Rechtsprechung

Abgefragt im RIS (Titel ‚Salzburger Pflanzenschutzgeräteüberprüfungsverordnung‘ bei Vwgh, Lvwg und Vfgh, 1. 1. 2027): keine
Entscheidung mit dieser Verordnung als Fundstelle. Ohne Rechtssatz also keine Rechtsprechungssätze; die Lesarten unten sind
Lesarten des Modells.

## Lesarten

* **Jahrestag (§ 4 Abs 1):** Das Intervall endet am Jahrestag des Prüftags. Nach der Gegenlesart (der Tag davor ist der letzte) läge bei
  einer Prüfung an einem Monatsersten auch der Monat der Plakette und damit ihr Ablauf früher.
* **Vier Monate (§ 4 Abs 2):** Die Grenze zählt mit `monateZurueck` (gleicher Tag des Monats, am Monatsende der letzte Tag),
  beide Grenzen gehören dazu. Die Grenztage sind eine Lesart.
* **„Mit Ablauf“ (§ 6 Abs 6 Z 1):** Die Plakette gilt bis einschließlich des letzten Tages des Zielmonats.
* **Kauf vor nicht mehr als fünf Jahren (§ 2 Abs 2 Z 3):** Der Jahrestag des Kaufs zählt noch.
* **Übergang (§ 13 Abs 3):** `uebergangsPruefung` gibt nach dem 31. März 2017 `none` (der Übergang greift nicht) und bis dahin den Befund
  über die Bestätigung der Werkstätte.

**Annahme:** Das Gerät ist in der Verwendung eines beruflichen Verwenders (§ 2 Abs 1), die Plakette ist eine nach § 6 Abs 5 angebrachte,
die Prüfung ist eine der autorisierten Werkstätte. Wer prüft oder ob die Werkstätte autorisiert ist, wird nicht gerechnet.

## Befunde

* **Verspätete Prüfung beginnt neu (`verspaetet_beginnt_neu`):** Anders als in der Steiermark (dort zählt eine verspätete Prüfung ab dem
  alten Termin) beginnt hier nach § 4 Abs 1 ein neues Intervall am Prüftag, wenn die Prüfung nach dem Ende des laufenden Intervalls
  liegt. Für eine Prüfung innerhalb der vier Monate vor dem Ende gilt Abs 2.
* **Die Plakette läuft über das Intervall hinaus (`plakette_monatsende_plus_zwei`):** Ein Intervallende im März 2027 hält die Plakette bis
  31. Mai 2027; das ist nicht das Intervall, sondern die Zusatzfrist des § 6 Abs 6 Z 1.
* **Nicht überprüfungspflichtig heißt nicht unzulässig:** `ja` in `einsatzWertung` bedeutet nur ‚diese Verordnung steht nicht entgegen‘.

## Nicht modelliert

* § 1 Abs 1 (Ziel); § 1 Abs 2 ist nur als Eingabe `imAnwendungsbereich` geführt.
* § 2 Abs 1 und Abs 3: regelmäßige Kalibrierung, Wartung und Wechsel der Zubehörteile (ohne Zahl und Frist).
* § 3: Liste der überprüfungspflichtigen Geräte und die Ausnahmen des Abs 2 (Gerätearten, keine Rechtsfolge im Modell).
* § 4 Abs 3: neuerliche Überprüfung bei Umständen während des Intervalls, angemessene Frist, Ungültigerklärung (Verwaltungsverfahren); das Einsatzverbot ist nur als Eingabe geführt.
* § 5 und Anlage 1: Prüfanleitung, Kontrollplatz, kalibrierte Geräte (nicht gelesen, nur als PDF).
* § 6 Abs 1 bis 5, Abs 7 bis 10: Berichte, Ausfertigungen, Format der Plakette (DIN A7), Register, Kostenersatz, Ungültigerklärung.
* § 7 Abs 2 und 3: Mitführen der Urkunde; die Gleichstellung der Ungültigerklärung (Verbot) ist nur als Eingabe geführt.
* § 8 Abs 1, 3 bis 9: Autorisierung für fünf Jahre, Anzeigen, Aufsicht, Widerruf, Register der Werkstätten.
* § 9: Werkstätten aus anderen Bundesländern.
* § 10: Verweis auf das Maß- und Eichgesetz und die Pflanzenschutzmittelverordnung 2011.
* § 12: Notifikation (EU-Richtlinie 2015/1535), kein Rechtsgehalt.
* Strafen: stehen nicht in dieser Verordnung, sondern im Salzburger Pflanzenschutzmittelgesetz 2014 (nicht Teil dieses Moduls).
* Anlage 2 (ÖNORMEN) und Anlage 3 (Muster der Plakette): Vordruck und Verweise, nicht gelesen.

@nicht-modelliert 20001054/p1@LSB40018989/abs1: Ziele und Anwendungsbereich der Verordnung
@nicht-modelliert 20001054/p2@LSB40018990/abs1: regelmäßige Kalibrierung nach Herstellerangaben, ohne Zahl und Frist
@nicht-modelliert 20001054/p2@LSB40018990/abs3: Wartung und Wechsel der Zubehörteile, ohne Zahl und Frist
@nicht-modelliert 20001054/p3@LSB40025475/abs1: Liste der überprüfungspflichtigen Gerätearten, Beschreibung ohne Rechtsfolge
@nicht-modelliert 20001054/p3@LSB40025475/abs2: Ausnahme für handgehaltene Geräte und Nützlingsausbringung, Tatbestand als Eingabe in § 2 Abs 2
@nicht-modelliert 20001054/p4@LSB40018992/abs3: neuerliche Überprüfung nach Anordnung, Verwaltungsverfahren mit Parteistellung
@nicht-modelliert 20001054/p5@LSB40018993/abs1: Überprüfung nach Anlage 1 oder ÖNORMEN, Anlage nicht gelesen
@nicht-modelliert 20001054/p5@LSB40018993/abs2: kalibrierte Geräte, ohne Zahl
@nicht-modelliert 20001054/p5@LSB40018993/abs3: Kontrollplatz nach Teil I Punkt 3 der Anlage 1
@nicht-modelliert 20001054/p6@LSB40025476/abs1: Ausfertigung des Prüfberichts, Aufbewahrung von fünf Jahren (Pflicht ohne Rechtsfolge im Modell)
@nicht-modelliert 20001054/p6@LSB40025476/abs2: Inhalt des Prüfberichts (Angaben, Vordruck)
@nicht-modelliert 20001054/p6@LSB40025476/abs3: Format und Angaben der Plakette (Vordruck nach Anlage 3)
@nicht-modelliert 20001054/p6@LSB40025476/abs4: Register der Plaketten, Aufzeichnungen, Kosten
@nicht-modelliert 20001054/p6@LSB40025476/abs5: Anbringen der Plakette, Lochung mit Monat und Registernummer
@nicht-modelliert 20001054/p6@LSB40025476/abs7: Ersatzprüfbericht gegen Kostenersatz
@nicht-modelliert 20001054/p6@LSB40025476/abs8: Erneuerung einer unkenntlich gewordenen Plakette, Ersatzbericht
@nicht-modelliert 20001054/p6@LSB40025476/abs9: eigenständiges Anbringen einer erneuerten Plakette
@nicht-modelliert 20001054/p6@LSB40025476/abs10: Ungültigerklärung durch die Landesregierung, Parteistellung
@nicht-modelliert 20001054/p7@LSB40018995/abs2: Urkunde mitführen oder verwahren, beglaubigte Übersetzung (Form)
@nicht-modelliert 20001054/p7@LSB40018995/abs3: Gleichstellung der Ungültigerklärung durch Verbot des Einsatzes im Land (§ 4 Abs 3 mit Maßgabe)
@nicht-modelliert 20001054/p8@LSB40018996/abs1: Autorisierung der Werkstatt für fünf Jahre durch Bescheid, technische und persönliche Voraussetzungen
@nicht-modelliert 20001054/p8@LSB40018996/abs3: Anzeige wesentlicher Änderungen, Bestand der Autorisierung bei Wechsel des Betreibers
@nicht-modelliert 20001054/p8@LSB40018996/abs4: Aufsicht und Weisungsbindung der Werkstätte
@nicht-modelliert 20001054/p8@LSB40018996/abs5: jährlicher Bericht bis 31. Jänner, Weitergabe der Daten
@nicht-modelliert 20001054/p8@LSB40018996/abs6: Einschränkung oder Widerruf der Autorisierung
@nicht-modelliert 20001054/p8@LSB40018996/abs7: Übergabe der Berichte nach Erlöschen der Autorisierung
@nicht-modelliert 20001054/p8@LSB40018996/abs8: Register der autorisierten Werkstätten im Internet
@nicht-modelliert 20001054/p8@LSB40018996/abs9: Höhere Bundeslehranstalt Francisco Josephinum gilt als Werkstätte
@nicht-modelliert 20001054/p9@LSB40018997: Werkstätten aus anderen Bundesländern (gleiche Regeln sinngemäß, Befristung höchstens fünf Jahre)
@nicht-modelliert 20001054/p10@LSB40025477: Verweis auf das Maß- und Eichgesetz und die Pflanzenschutzmittelverordnung 2011
@nicht-modelliert 20001054/p11@LSB40018999: Umsetzungshinweis zur Richtlinie 2009/128/EG
@nicht-modelliert 20001054/p12@LSB40025478: Notifikationsverfahren, kein Rechtsgehalt
@nicht-modelliert 20001054/p13@LSB40025479/abs1: Inkrafttreten am 25. November 2016 (in Geltungsbeginn)
@nicht-modelliert 20001054/p13@LSB40025479/abs2: Außerkrafttreten der Verordnung von 1992
@nicht-modelliert 20001054/p13@LSB40025479/abs4: Änderungen zum 22. Dezember 2021 (Anlage 1 und § 3 Abs 1, § 6 Abs 3, § 10, § 12)
@nicht-modelliert 20001054/p13@LSB40025479/abs3/satz2: Überprüfungen nach anderer Prüfanleitung entsprechen Anhang II, Gleichwertigkeit als Tatsache
@nicht-modelliert 20001054/p13@LSB40025479/abs3/satz3: Ausfertigung und Plakette frühestens am Tag der Rechtskraft
@nicht-modelliert 20001054/p13@LSB40025479/abs3/satz5: Verweis auf § 6 Abs 9
@nicht-modelliert 20001054/p13@LSB40025479/abs5: Übergang für Granulat- und Beizgeräte aus anderen Bundesländern
-/

-- Modultabelle: §§ 2, 4, 6, 7, 8, 13 Salzburger Pflanzenschutzgeräteüberprüfungsverordnung 2016 (Einsatzpflicht, Intervall, Plakette, Übergang) | `beispielOhnePlakette`, `verspaetet_beginnt_neu`, `plakette_monatsende_plus_zwei`

namespace AustrianLawLean.SbgPSGPruefV.Ueberpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ja nein offen und oder ofBool)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Inkrafttreten der Verordnung (§ 13 Abs 1). -/
def inkrafttreten : Datum := ⟨2016, 11, 25⟩

/-- Ab diesem Tag darf ein überprüfungspflichtiges Gerät nur mit gültiger Bescheinigung eingesetzt werden (§ 2 Abs 2). -/
def einsatzpflichtAb : Datum := ⟨2016, 11, 27⟩

/-- Letzter Tag, bis zu dem eine Überprüfung vor der Rechtskraft der Autorisierung unter den Übergang fällt (§ 13 Abs 3 Satz 1). -/
def uebergangBis : Datum := ⟨2017, 3, 31⟩

/-- Ende des Überprüfungsintervalls nach einer Prüfung am `pruefTag`: drei Jahre ab dem Tag der Überprüfung (§ 4 Abs 1),
gerechnet am Jahrestag (Lesart). Das gilt auch für eine Übergangsprüfung vor der Rechtskraft der Autorisierung: Ihr Intervall beginnt mit
dem Tag ihrer Durchführung (§ 13 Abs 3 Satz 4). @key 20001054/p13@LSB40025479/abs3/satz4 -/
def intervallEnde (pruefTag : Datum) : Datum := pruefTag.plusJahre 3

/-- Liegt die Prüfung höchstens vier Monate vor dem Ende des laufenden Intervalls (§ 4 Abs 2)? Beide Grenzen gehören dazu
(Lesart); `monateZurueck` rechnet die Grenze am Monatsende zurück. -/
def imVierMonatsFenster (laufendesEnde pruefTag : Datum) : Bool :=
  Datum.le (monateZurueck laufendesEnde 4) pruefTag && Datum.le pruefTag laufendesEnde

/-- Beginn des nächsten Intervalls nach der Prüfung am `pruefTag`. Im Fenster des § 4 Abs 2 beginnt es mit dem Ende des
laufenden Intervalls; sonst (auch bei einer verspäteten Prüfung nach dem Ende) mit dem Prüftag (§ 4 Abs 1). Annahme: positives
Prüfergebnis und keine nach § 4 Abs 3 angeordnete Prüfung (dort beginnt das neue Intervall immer mit dem Prüftag). @key 20001054/p4@LSB40018992/abs1 @key 20001054/p4@LSB40018992/abs2 -/
def naechsterBeginn (laufendesEnde pruefTag : Datum) : Datum :=
  if imVierMonatsFenster laufendesEnde pruefTag then laufendesEnde else pruefTag

/-- Letzter Gültigkeitstag der Prüfplakette: der letzte Tag des zweiten Kalendermonats nach dem Monat des Intervallendes
(§ 6 Abs 6 Z 1). Nur Jahr und Monat von `intervallEndeTag` zählen. @key 20001054/p6@LSB40025476/abs6/satz1 @key 20001054/p6@LSB40025476/abs6/z1 -/
def plaketteBis (intervallEndeTag : Datum) : Datum :=
  let d := intervallEndeTag.plusMonate 2
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 7 Abs 1 letzter Satz: Eine gleichwertige Bescheinigung endet spätestens mit Ablauf des zweiten Kalendermonats, der auf das Ende
des Prüfzeitraums nach ihren eigenen Rechtsvorschriften folgt. `gueltigUndUnversehrt` ist der Befund über die Gültigkeit nach jenen
Vorschriften und die Unversehrtheit. @key 20001054/p7@LSB40018995/abs1 -/
def gleichwertigWirkt (zeitraumEnde t : Datum) (gueltigUndUnversehrt : Wertung) : Wertung :=
  if Datum.le t (plaketteBis zeitraumEnde) then gueltigUndUnversehrt else nein

/-- Ende des nächsten Intervalls nach der Prüfung am `pruefTag` (§ 4 Abs 1 und 2). -/
def naechstesEnde (laufendesEnde pruefTag : Datum) : Datum := intervallEnde (naechsterBeginn laufendesEnde pruefTag)

/-- Tatsachen zu einer Prüfplakette (§ 6 Abs 3 bis 6). Pflichtfelder. -/
structure Plakette where
  /-- Ende des Überprüfungsintervalls, wie es auf der Plakette steht. -/
  intervallEnde : Datum
  /-- § 6 Abs 6 Z 2: Angaben lesbar, Vollständigkeit und Echtheit nicht in Frage gestellt. `offen`, solange der Befund fehlt. -/
  unbeschaedigt : Wertung
  /-- § 6 Abs 6 Z 3: für ungültig erklärt (§ 6 Abs 10 oder § 4 Abs 3). -/
  ungueltigErklaert : Bool

/-- Wirkt die Plakette am Tag `t`? Nach dem letzten Gültigkeitstag `nein`, nach einer Ungültigerklärung `nein`, sonst der Befund über die
Unversehrtheit. @key 20001054/p6@LSB40025476/abs6/z2 @key 20001054/p6@LSB40025476/abs6/z3 -/
def plaketteWirkt (p : Plakette) (t : Datum) : Wertung :=
  if p.ungueltigErklaert then nein
  else if Datum.le t (plaketteBis p.intervallEnde) then p.unbeschaedigt else nein

/-- Tatsachen zu einem Einsatz am Tag `t` (§ 2 Abs 2). Alle Felder sind Pflichtangaben, keine Voreinstellung. -/
structure Einsatz where
  /-- § 1 Abs 2: Fläche und Zweck, auf die das Salzburger Pflanzenschutzmittelgesetz 2014 anzuwenden ist. -/
  imAnwendungsbereich : Bool
  /-- Überprüfungspflichtig nach § 3 Abs 1 in der am Tag geltenden Fassung und nicht nach § 3 Abs 2 ausgenommen. -/
  pflichtig : Bool
  /-- § 2 Abs 2 Z 1: die Prüfplakette nach § 6, falls am Gerät. -/
  plakette : Option Plakette
  /-- § 7 Abs 3 mit § 4 Abs 3: Der Einsatz ist nach einer angeordneten Nachprüfung verboten. Das betrifft nur Geräte mit gleichwertiger
  Bescheinigung (bei der Salzburger Plakette wirkt die Ungültigerklärung); sonst `false` setzen. -/
  verbotNachNachpruefung : Bool
  /-- § 2 Abs 2 Z 2: gleichwertige Bescheinigung nach § 7, falls vorhanden: Ende ihres Prüfzeitraums. -/
  gleichwertigEnde : Option Datum
  /-- Befund über Gültigkeit nach den eigenen Vorschriften und Unversehrtheit der Bescheinigung (§ 7 Abs 1). -/
  gleichwertigGueltig : Wertung
  /-- § 2 Abs 2 Z 3: Kaufdatum, falls das Gerät neu ist. -/
  neuKauf : Option Datum
  /-- § 2 Abs 2 Z 3: der Kauf kann durch Belege des Verkäufers nachgewiesen werden. -/
  kaufbeleg : Wertung

/-- § 2 Abs 2: Steht die Verordnung dem Einsatz am Tag `t` entgegen? `ja`: sie steht nicht entgegen (andere Vorschriften bleiben
offen); `nein`: der Einsatz ist nach § 2 Abs 2 nicht zulässig; `offen`: eine Tatfrage fehlt. Vor dem 27. November 2016 `none`
(nicht geregelt, nie `ja`). Die Kaufjahre zählen am Jahrestag mit (Lesart). @key 20001054/p2@LSB40018990/abs2 @key 20001054/p1@LSB40018989/abs2 -/
def einsatzWertung (e : Einsatz) (t : Datum) : Option Wertung :=
  if Datum.lt t einsatzpflichtAb then none
  else if !e.imAnwendungsbereich || !e.pflichtig then some ja
  else if e.verbotNachNachpruefung then some nein
  else
    let z1 : Wertung := match e.plakette with
      | none => nein
      | some p => plaketteWirkt p t
    let z2 : Wertung := match e.gleichwertigEnde with
      | none => nein
      | some d => gleichwertigWirkt d t e.gleichwertigGueltig
    let z3 : Wertung := match e.neuKauf with
      | none => nein
      | some k => if Datum.le k t && Datum.le t (k.plusJahre 5) then e.kaufbeleg else nein
    some (oder (oder z1 z2) z3)

/-- § 13 Abs 3 Satz 1: Eine bis 31. März 2017 vor der Rechtskraft der Autorisierung durchgeführte Überprüfung gilt als Überprüfung
nach dieser Verordnung, wenn die Werkstätte das bestätigt. `none`: nach dem 31. März 2017 greift der Übergang nicht.
Annahme: Es geht um eine Überprüfung vor der Rechtskraft der Autorisierung; eine spätere reguläre braucht die Bestätigung nicht.
Der Befund über die Bestätigung ist eine Wertung, `offen` bis dahin. @key 20001054/p13@LSB40025479/abs3/satz1 -/
def uebergangsPruefung (durchgefuehrt : Datum) (bestaetigt : Wertung) : Option Wertung :=
  if Datum.le durchgefuehrt uebergangBis then some bestaetigt else none

/-- § 8 Abs 2: Die Bestätigung der Bundeslehranstalt darf zum Zeitpunkt der Antragstellung nicht älter als sechs Monate sein.
Lesart: der Tag, der sechs Monate vor dem Antrag liegt (am Monatsende der letzte Tag), zählt noch.
@key 20001054/p8@LSB40018996/abs2 -/
def bestaetigungJung (ausgestellt antrag : Datum) : Bool :=
  Datum.le (monateZurueck antrag 6) ausgestellt && Datum.le ausgestellt antrag

/-! ## Beispiele

Jede Funktion mit mehreren Ausgängen hat ein Beispiel für jeden Ausgang. -/

/-- Ein Gerät ohne Plakette, ohne Bescheinigung, nicht neu: nicht zulässig nach § 2 Abs 2. -/
def beispielOhnePlakette : Einsatz :=
  { imAnwendungsbereich := true, pflichtig := true, plakette := none, verbotNachNachpruefung := false, gleichwertigEnde := none, gleichwertigGueltig := nein,
    neuKauf := none, kaufbeleg := nein }

/-- Ein neues Gerät, gekauft am 1. Jänner 2022, Beleg vorhanden: der Einsatz am Jahrestag (2027) ist noch durch Kauf gedeckt. -/
def beispielNeu : Einsatz :=
  { beispielOhnePlakette with neuKauf := some ⟨2022, 1, 1⟩, kaufbeleg := ja }

example : einsatzWertung beispielOhnePlakette ⟨2027, 1, 1⟩ = some nein := rfl
example : einsatzWertung beispielOhnePlakette ⟨2016, 11, 26⟩ = none := rfl
example : einsatzWertung { beispielOhnePlakette with pflichtig := false } ⟨2027, 1, 1⟩ = some ja := rfl
example : einsatzWertung beispielNeu ⟨2027, 1, 1⟩ = some ja := rfl
example : einsatzWertung beispielNeu ⟨2027, 1, 2⟩ = some nein := rfl
example : einsatzWertung { beispielOhnePlakette with plakette := some ⟨⟨2027, 3, 15⟩, offen, false⟩ } ⟨2027, 4, 1⟩ = some offen := rfl

example : intervallEnde ⟨2020, 6, 15⟩ = ⟨2023, 6, 15⟩ := rfl
example : naechsterBeginn ⟨2023, 6, 15⟩ ⟨2023, 3, 1⟩ = ⟨2023, 6, 15⟩ := rfl
example : naechsterBeginn ⟨2023, 6, 15⟩ ⟨2023, 1, 31⟩ = ⟨2023, 1, 31⟩ := rfl
example : naechsterBeginn ⟨2023, 6, 15⟩ ⟨2023, 2, 15⟩ = ⟨2023, 6, 15⟩ := rfl
example : naechsterBeginn ⟨2023, 6, 15⟩ ⟨2023, 2, 14⟩ = ⟨2023, 2, 14⟩ := rfl
example : naechsterBeginn ⟨2023, 6, 15⟩ ⟨2023, 7, 1⟩ = ⟨2023, 7, 1⟩ := rfl

example : plaketteBis ⟨2027, 3, 15⟩ = ⟨2027, 5, 31⟩ := rfl
example : plaketteBis ⟨2027, 12, 1⟩ = ⟨2028, 2, 29⟩ := rfl
example : plaketteWirkt ⟨⟨2027, 3, 15⟩, ja, false⟩ ⟨2027, 5, 31⟩ = ja := rfl
example : plaketteWirkt ⟨⟨2027, 3, 15⟩, ja, false⟩ ⟨2027, 6, 1⟩ = nein := rfl

example : plaketteWirkt ⟨⟨2027, 3, 15⟩, ja, true⟩ ⟨2027, 1, 1⟩ = nein := rfl
example : einsatzWertung { beispielOhnePlakette with imAnwendungsbereich := false } ⟨2027, 1, 1⟩ = some ja := rfl
example : gleichwertigWirkt ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ja = ja := rfl
example : gleichwertigWirkt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ja = nein := rfl
example : gleichwertigWirkt ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ offen = offen := rfl
example : naechstesEnde ⟨2023, 6, 15⟩ ⟨2023, 3, 1⟩ = ⟨2026, 6, 15⟩ := rfl
example : naechstesEnde ⟨2023, 6, 15⟩ ⟨2023, 7, 1⟩ = ⟨2026, 7, 1⟩ := rfl
example : einsatzWertung { beispielNeu with verbotNachNachpruefung := true } ⟨2027, 1, 1⟩ = some nein := rfl
example : uebergangsPruefung ⟨2017, 3, 31⟩ ja = some ja := rfl
example : uebergangsPruefung ⟨2017, 4, 1⟩ ja = none := rfl
example : intervallEnde ⟨2017, 2, 10⟩ = ⟨2020, 2, 10⟩ := rfl

example : bestaetigungJung ⟨2026, 12, 30⟩ ⟨2027, 6, 30⟩ = true := rfl
example : bestaetigungJung ⟨2026, 12, 29⟩ ⟨2027, 6, 30⟩ = false := rfl

/-! ## Befunde

* `verspaetet_beginnt_neu`: Eine Prüfung nach dem Ende des laufenden Intervalls beginnt ein neues Intervall mit dem Prüftag,
  nicht mit dem alten Termin. -/
theorem verspaetet_beginnt_neu (laufendesEnde pruefTag : Datum) (h : Datum.lt laufendesEnde pruefTag = true) :
    naechsterBeginn laufendesEnde pruefTag = pruefTag := by
  have h2 : Datum.le pruefTag laufendesEnde = false := by
    rw [Bool.eq_false_iff]
    intro h3
    unfold Datum.le at h3
    unfold Datum.lt at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h h3
    omega
  unfold naechsterBeginn imVierMonatsFenster
  simp [h2]

/-- Eine für ungültig erklärte Plakette wirkt an keinem Tag mehr (§ 6 Abs 6 Z 3). -/
theorem ungueltig_erklaert_wirkt_nie (d t : Datum) (w : Wertung) : plaketteWirkt ⟨d, w, true⟩ t = nein := by
  simp [plaketteWirkt]

example : plaketteWirkt ⟨⟨2027, 3, 15⟩, ja, true⟩ ⟨2026, 1, 1⟩ = nein := ungueltig_erklaert_wirkt_nie _ _ _

/-- Ein Intervallende im März 2027 hält die Plakette bis 31. Mai 2027. -/
theorem plakette_monatsende_plus_zwei : plaketteBis ⟨2027, 3, 1⟩ = ⟨2027, 5, 31⟩ := rfl

end AustrianLawLean.SbgPSGPruefV.Ueberpruefung
