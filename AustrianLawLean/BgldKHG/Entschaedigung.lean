import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Burgenländisches Katastrophenhilfegesetz: Entschädigung und Anmeldung (§§ 25, 26, 29)

Fassung: RIS, Burgenländisches Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 10000189,
Katastrophenhilfegesetz, LGBl. Nr. 5/1986, zuletzt geändert durch LGBl. Nr. 40/2018). Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 29 Abs 1** (`LBG40015886`): „Leistungsverpflichteten nach den §§ 25 und 26 gebührt eine angemessene Entschädigung (Schadloshaltung). Entgangener Gewinn ist nicht zu ersetzen. Ein solcher Anspruch besteht nicht, insoweit die schädliche Maßnahme ausschließlich oder überwiegend der Abwehr von Schäden vom Verpflichteten selbst oder seinen Angehörigen diente. […]“
* **§ 29 Abs 2** (`LBG40015886`): „Erleidet eine im Katastrophenhilfsdienst tätige oder im Sinne des § 27 zur Hilfeleistung aufgebotene Person bei Durchführung ihrer auf Grund dieses Gesetzes obliegenden Verpflichtung an ihrem Leben oder an ihrer Gesundheit Schaden, hat das Land den Schaden nur insoweit zu ersetzen, als dieser nicht auf Grund anderer gesetzlicher Bestimmungen oder privatrechtlicher Vereinbarungen abgegolten ist.“
* **§ 29 Abs 3 Satz 1 und 2** (`LBG40015886`): „Ansprüche nach Abs. 1 und 2 sind bei sonstigem Verlust binnen drei Monaten ab Kenntnis schriftlich beim Land anzumelden. Sofern über die begehrte Entschädigung dem Grunde oder der Höhe nach innerhalb von sechs Monaten ab Anmeldung keine Übereinkunft erzielt wird, können solche Ansprüche bei jener Bezirksverwaltungsbehörde, in deren Sprengel die die Forderung begründende Handlung gesetzt wurde, geltend gemacht werden.“
* **§ 25 Abs 1 und 2** (`LBG40015884`, gekürzt): „Über Anordnung des Einsatzleiters (§ 19) hat jedermann im notwendigen Umfang den Einsatzkräften das Betreten von Liegenschaften, Gebäuden und Betriebsanlagen, die im Einsatzbereich liegen, zu gestatten […]“ und „Jedermann ist verpflichtet, dem Einsatzleiter im Katastrophenfall die in seinem Besitz befindlichen, benötigten Hilfsmittel, insbesondere Fahrzeuge, Baumaschinen und sonstige Arbeitsgeräte zur Verfügung zu stellen bzw. deren Benützung zu gestatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim RIS nach der Norm ‚Katastrophenhilfegesetz‘ (Rechtssätze bei VwGH, Justiz und VfGH, Entscheidungstexte bei VwGH, Justiz und
Landesverwaltungsgerichten; Stand Dezember 2026): keine Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Entgangener Gewinn ist nach Abs 1 nie zu ersetzen (`anspruch_entgangener_gewinn_nie`)**: § 29 Abs 1 Satz 2 schließt ihn für die Leistungsverpflichteten nach §§ 25, 26 aus. Für den Personenschaden nach Abs 2 sagt der Text zum Verdienstausfall nichts: `offen`, außer der Schaden ist ganz abgegolten. Bei den Leistungsverpflichteten nach §§ 25 und 26 bleibt nur die „angemessene Entschädigung“ (Schadloshaltung), deren Höhe das Modell nicht berechnet.
* **Eigenschutz schließt den Schaden aus (`anspruch_eigenschutz_schliesst_aus`)**: Diente die Maßnahme ausschließlich oder überwiegend der Abwehr von Schäden vom Verpflichteten selbst oder seinen Angehörigen, besteht der Anspruch nach Abs 1 nicht. Das Gesetz sagt „überwiegend“; ob das im Einzelfall zutrifft, ist eine Eingabe.
* **Abgeltung bei Personenschaden (`Anspruch.besteht`, Beispiel)**: Das Land ersetzt den Schaden an Leben oder Gesundheit „nur insoweit“ (Abs 2), als er nicht anderweitig abgegolten ist. Ist er ganz abgegolten, ist es `nein`; ist er teilweise abgegolten, antwortet das Modell `offen`, weil der Rest nicht berechnet wird.
* **Eigenschutz als Ganzes (Lesart)**: Abs 1 schließt den Anspruch aus, „insoweit“ die Maßnahme ausschließlich oder überwiegend dem Eigenschutz diente. Das Modell nimmt die Feststellung, dass das für den ganzen geltend gemachten Schaden gilt, als Eingabe; eine Aufteilung rechnet es nicht.
* **Anmeldefrist (`anmeldungRechtzeitig`)**: Die Anmeldung ist binnen drei Monaten ab Kenntnis zu machen, „bei sonstigem Verlust“. Das Modell rechnet das Ende als gleichnamigen Tag des dritten Monats danach (Lesart: Klemmregel wie in § 32 Abs 2 AVG, `Datum.plusMonate`). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, rückt es auf den nächsten Werktag: nach § 33 Abs 2 AVG für verfahrensrechtliche Fristen und nach Art 5 EuFrÜb für materiellrechtliche (VwGH 95/18/0786) gleich. Am 24. Dezember und am Karfreitag, wo beide Regeln auseinandergehen, bleibt es `offen`. Eingabe ist der Tag, an dem die Anmeldung beim Land einlangt (Lesart: materiellrechtliche Frist, der Postlauf zählt mit). Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist bis zum so verlängerten Ende `offen` (COVID-19-VwBG § 2).
* **Weg zur Bezirksverwaltungsbehörde (`bvbWegOffen`)**: Erst nach sechs Monaten ab Anmeldung ohne Übereinkunft ist der Weg zur Bezirksverwaltungsbehörde eröffnet. Ist eine Übereinkunft erzielt, ist der Weg nicht eröffnet; vor Ablauf der sechs Monate ohne Übereinkunft bleibt es `offen`.

## Geltungsbeginn

Die Fristen des § 29 Abs 3 gelten in der Fassung, die mit LGBl. Nr. 79/2013 am 1. Jänner 2014 in Kraft trat (§ 36 Abs 4 in der RIS-Fassung gelesen). Für Kenntnis bis 31. Dezember 2013 rechnet das Modell nicht (`offen`, Stichtag im Modul `anmeldungRechtzeitig` und `bvbWegOffen`). Gelesen: §§ 25, 26, 29, 36 im RIS-Volltext.

## Nicht modelliert

* § 24 Abs 2 (Freimachen des Einsatzbereichs; Inhaber haben die Entfernung von Gegenständen ‚ohne Ersatzanspruch zu dulden‘): nicht als Ausschluss erfasst.
* Die Subsidiarität nach § 29 Abs 1 letzter Satz (das Land leistet nur „mangels anderer Entschädigungs- bzw. Leistungsverpflichteter“): als Eingabe nicht erfasst; das Modell sagt `ja` gegenüber dem Land, ohne Rangprüfung.
* Die Höhe der Entschädigung (Schadloshaltung, Verweis auf das Eisenbahn-Enteignungsentschädigungsgesetz in § 29 Abs 3 Satz 3) und das Verfahren der Bezirksverwaltungsbehörde (Bescheid).
* § 25 Abs 3 (Bescheinigung über die Inanspruchnahme) und § 25 Abs 4, § 26 (Unterkunft, Aufhebung), § 27 (Dienstleistungen, Mindestalter 16 Jahre, Zumutbarkeit), § 28 (Schonung, Rückstellung von Hilfsmitteln, militärische Sachen) und § 30 (Kostenersatz an Gemeinden; Ermessen der Landesregierung).
* § 29 Abs 4 (mutwillig veranlasster Einsatz: Kostenersatz nach zivilrechtlichen Vorschriften). Die Strafbestimmungen stehen in `BgldKHG/Strafen.lean`.
* Der Beginn der Dreimonatsfrist, wenn die Kenntnis erst nach dem Ereignis entsteht; was „Kenntnis“ bedeutet (Wertung).
* Die Zuständigkeit nach dem Sprengel (die Bezirksverwaltungsbehörde des Sprengels der Handlung), der Inhalt der Anmeldung und die Schriftlichkeit (keine Prüfung).
* Frühere Fassungen dieser Paragraphen (Änderungen LGBl. Nr. 79/2013 zu § 25 Abs 4, § 26 Abs 2 und § 29 Abs 3, in Kraft 1. Jänner 2014): Die Fristen rechnet das Modell nach der Fassung ab 1. Jänner 2014. Für Kenntnis bis 31. Dezember 2013 antwortet es `offen` (`anmeldung_vor_2014_offen`); der Inhalt der älteren Fassung ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25, 29 Bgld. Katastrophenhilfegesetz | `anspruch_eigenschutz_schliesst_aus`, `anmeldung_sonntag_ende`

namespace AustrianLawLean.BgldKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-! ## § 29 Abs 1 und 2: Anspruch dem Grunde nach -/

/-- Was der Anspruch ersetzt haben will (§ 29 Abs 1 und 2). -/
inductive Posten where
  /-- Schaden des Leistungsverpflichteten nach §§ 25 und 26 (§ 29 Abs 1 Satz 1). -/
  | schaden
  /-- Entgangener Gewinn eines Leistungsverpflichteten nach §§ 25 und 26: nie zu ersetzen (§ 29 Abs 1 Satz 2). -/
  | entgangenerGewinnVerpflichtete
  /-- Verdienstausfall oder entgangener Gewinn aus einem Personenschaden nach § 29 Abs 2: das Gesetz sagt dazu nichts. -/
  | entgangenerGewinnPersonenschaden
  /-- Schaden an Leben oder Gesundheit einer im Katastrophenhilfsdienst tätigen oder aufgebotenen Person (§ 29 Abs 2). -/
  | personenschaden
  deriving DecidableEq, Repr

/-- Wie weit ein Personenschaden auf anderem Weg abgegolten ist (§ 29 Abs 2: „nur insoweit“). -/
inductive Abgeltung where
  | keine
  | teilweise
  | ganz
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Anspruch nach § 29. Alle Felder sind Pflichtangaben, ohne Voreinstellung. -/
structure Anspruch where
  /-- Die Art des geltend gemachten Schadens. -/
  posten : Posten
  /-- Die schädliche Maßnahme diente ausschließlich oder überwiegend der Abwehr von Schäden vom Verpflichteten
      selbst oder seinen Angehörigen (§ 29 Abs 1 Satz 3). Gilt nur für `schaden`. -/
  eigenschutz : Wertung
  /-- Der Schaden an Leben oder Gesundheit ist auf Grund anderer gesetzlicher Bestimmungen oder privatrechtlicher
      Vereinbarungen abgegolten (§ 29 Abs 2). Gilt nur für den Personenschaden. -/
  abgegolten : Abgeltung

/-- Ob der Anspruch dem Grunde nach besteht (§ 29 Abs 1 und 2). `ja` heißt nur „dem Grunde nach“; die Höhe rechnet das Modell
    nicht. Entgangener Gewinn eines Verpflichteten ist `nein`; beim Personenschaden `offen`, ganz abgegolten `nein`. Eigenschutz schließt den Schaden nach Abs 1 aus (`nein`, `offen` bei offenem Eigenschutz). Bei Abs 2
    ist nach ganzer Abgeltung `nein`, nach teilweiser `offen` (der Rest wird nicht berechnet). -/
def Anspruch.besteht (a : Anspruch) : Wertung :=
  match a.posten with
  | .entgangenerGewinnVerpflichtete => .nein
  | .entgangenerGewinnPersonenschaden => match a.abgegolten with
    | .ganz => .nein
    | _ => .offen
  | .schaden => match a.eigenschutz with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen
  | .personenschaden => match a.abgegolten with
    | .keine => .ja
    | .teilweise => .offen
    | .ganz => .nein

/-- § 29 Abs 1 Satz 2: Den Leistungsverpflichteten nach §§ 25, 26 wird entgangener Gewinn bei keinem Eigenschutz- oder Abgeltungsstand
    ersetzt. Ausgewiesen (Entfaltung der Definition). -/
theorem anspruch_entgangener_gewinn_nie (e : Wertung) (ab : Abgeltung) :
    Anspruch.besteht ⟨.entgangenerGewinnVerpflichtete, e, ab⟩ = .nein := rfl

/-- Ein verletzter Helfer mit Verdienstausfall bekommt kein `nein` aus dem Ausschluss des Abs 1. -/
example : Anspruch.besteht ⟨.entgangenerGewinnPersonenschaden, .nein, .keine⟩ = .offen ∧
    Anspruch.besteht ⟨.entgangenerGewinnPersonenschaden, .nein, .ganz⟩ = .nein := by decide

/-- § 29 Abs 1 Satz 3: Eigenschutz schließt den Schaden aus, unabhängig von einer Abgeltung; ohne Eigenschutz besteht er. -/
theorem anspruch_eigenschutz_schliesst_aus (ab : Abgeltung) :
    Anspruch.besteht ⟨.schaden, .ja, ab⟩ = .nein ∧ Anspruch.besteht ⟨.schaden, .nein, ab⟩ = .ja ∧
      Anspruch.besteht ⟨.schaden, .offen, ab⟩ = .offen := by
  cases ab <;> decide

/-- Nicht-Leerheit: ein Schaden an der Sache eines Leistungsverpflichteten, ohne Eigenschutz, besteht dem Grunde nach. -/
example : Anspruch.besteht ⟨.schaden, .nein, .keine⟩ = .ja := by decide

/-- Nicht-Leerheit: Personenschaden ganz, teilweise und nicht abgegolten. -/
example : Anspruch.besteht ⟨.personenschaden, .nein, .ganz⟩ = .nein ∧
    Anspruch.besteht ⟨.personenschaden, .nein, .teilweise⟩ = .offen ∧
    Anspruch.besteht ⟨.personenschaden, .nein, .keine⟩ = .ja := by decide

/-! ## § 29 Abs 3: Anmeldung und Weg zur Bezirksverwaltungsbehörde -/

/-- Stichtag: Fassung ab 1. Jänner 2014 (LGBl. Nr. 79/2013); Kenntnis bis zu diesem Tag ist `offen`. -/
def stichtag : Datum := ⟨2013, 12, 31⟩


/-- Ob die Anmeldung, die am Tag `anmeldung` beim Land einlangt, rechtzeitig ist (Stichtag 31. Dezember 2013): § 29 Abs 3 Satz 1 („binnen
    drei Monaten ab Kenntnis“, „bei sonstigem Verlust“). Rechnerisches Ende ist der gleichnamige Tag des dritten Monats nach der Kenntnis
    (`Datum.plusMonate`, Klemmregel). Ein freier Endtag rückt auf den nächsten Werktag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb); wo beide
    auseinandergehen und bei Fristen, die das Frühjahr 2020 berühren, `offen`. -/
def anmeldungRechtzeitig (kenntnis anmeldung : Datum) : Wertung :=
  if Datum.le kenntnis stichtag then .offen
  else antragsfrist kenntnis (kenntnis.plusMonate 3) anmeldung

/-- Vor dem 1. Jänner 2014 gilt die Fassung von § 29 Abs 3 nicht, die hier gerechnet ist (§ 36 Abs 4 in der Fassung LGBl. Nr. 79/2013):
    für Kenntnis bis 31. Dezember 2013 antwortet das Modell `offen`. -/
theorem anmeldung_vor_2014_offen (kenntnis anmeldung : Datum) (h : Datum.le kenntnis stichtag = true) :
    anmeldungRechtzeitig kenntnis anmeldung = .offen := by
  simp [anmeldungRechtzeitig, h]

/-- § 29 Abs 3 Satz 2: Der Weg zur Bezirksverwaltungsbehörde steht nach Ablauf von sechs Monaten ab Anmeldung offen, wenn keine
    Übereinkunft erzielt wurde. Bis zum Ende der sechs Monate, bei freiem letzten Tag bis zum nächsten Werktag (ob § 33 Abs 2 AVG hier gilt, ist offen),
    ist eine Übereinkunft noch möglich; dann `offen`. Ob die Anmeldung rechtzeitig war, prüft `anmeldungRechtzeitig`; hier ist sie vorausgesetzt. `einigung` ist der Stand am Tag `heute` (Tatsache, Pflichtangabe). Ist eine Übereinkunft da,
    ist der Weg `nein`. Vor Ablauf der sechs Monate ohne Übereinkunft ist es `offen`. -/
def bvbWegOffen (anmeldung heute : Datum) (einigung : Bool) : Wertung :=
  if Datum.le anmeldung stichtag then .offen
  else if einigung then .nein
  else if rechtzeitigMitOderOhneVerschiebung (anmeldung.plusMonate 6) heute = .nein then .ja
  else .offen

/-- Die Frist endet am 30. April 2027 (Freitag, Werktag): am 30. April rechtzeitig, am 1. Mai (Feiertag) nicht mehr. -/
theorem anmeldung_grenze_april_2027 :
    anmeldungRechtzeitig ⟨2027, 1, 30⟩ ⟨2027, 4, 30⟩ = .ja ∧
    anmeldungRechtzeitig ⟨2027, 1, 30⟩ ⟨2027, 5, 1⟩ = .nein := by decide +kernel

/-- Klemmregel: Kenntnis am 31. Jänner 2027, das Ende ist der 30. April 2027 (Freitag). -/
example : anmeldungRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ = .ja := by decide +kernel

/-- Rechnerisches Ende auf einem Sonntag (9. Mai 2027, Kenntnis 9. Februar 2027): das Ende rückt auf Montag, 10. Mai. -/
theorem anmeldung_sonntag_ende :
    anmeldungRechtzeitig ⟨2027, 2, 9⟩ ⟨2027, 5, 10⟩ = .ja ∧
    anmeldungRechtzeitig ⟨2027, 2, 9⟩ ⟨2027, 5, 11⟩ = .nein := by decide +kernel

/-- Kenntnis am 20. Jänner 2020: die drei Monate hätten am 20. April 2020 geendet; im Mai 2020 ist das Ergebnis `offen`. -/
example : anmeldungRechtzeitig ⟨2020, 1, 20⟩ ⟨2020, 5, 4⟩ = .offen := by decide +kernel

/-- Nicht-Leerheit für die Weg-Frage: ohne Übereinkunft, nach sechs Monaten: ja; mit Übereinkunft: nein; davor: offen. -/
example : bvbWegOffen ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ false = .ja ∧
    bvbWegOffen ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ false = .offen ∧
    bvbWegOffen ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ false = .offen ∧
    bvbWegOffen ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ true = .nein := by decide +kernel

end AustrianLawLean.BgldKHG.Entschaedigung
