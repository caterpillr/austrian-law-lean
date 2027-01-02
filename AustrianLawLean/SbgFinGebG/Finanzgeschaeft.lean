import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Finanzgebarungsgesetz (Salzburg, Gesetzesnummer 20000859)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Finanzgebarungsgesetz, Gesetzesnummer 20000859, Fassung, die am 2. Jänner 2027 gilt (abgerufen am
1. Jänner 2027). Dokumentnummern (`LSB…`) der zitierten Paragraphen: § 3 `LSB40015067`, § 8 `LSB40024068`. Eine frühere Fassung
von § 8 Abs 4 (LGBl Nr 59/2013) ist außer Kraft; nicht modelliert.

Das Gesetz regelt Rechtsträger im Land Salzburg (§ 2 Z 3): das Land, die Stadt Salzburg, die übrigen Gemeinden, die Gemeindeverbände
und die Rechtsträger nach ESVG. Modelliert sind § 3 Abs 2 (Verbote), § 3 Abs 3 (Voraussetzungen für ein Finanzgeschäft), § 3 Abs 6
(Unternehmen mit Beteiligung), § 8 Abs 1, 2 und 5 (Geltungsbeginn, Übergang). Ob ein Geschäft zulässig ist, entscheiden die Eingaben;
die Funktionen sagen nur, ob eine Vorschrift entgegensteht.

Fassung: Gesetzesnummer `20000859`: § 3 (`LSB40015067`), § 8 (`LSB40024068`).

Zitierte Nachbarnorm: § 10 (`LSB40018838`).

## Geltungsbeginn

Nach § 8 Abs 1 tritt das Gesetz am 1. Juli 2013 in Kraft und ist auf Maßnahmen anzuwenden, die nach diesem Zeitpunkt ergriffen werden.
Die Funktionen mit Datum bekommen das Datum der Maßnahme als Zahl JJJJMMTT (`stichtag`, 1. Juli 2013 = `20130701`); `abs6` und
`verbotNachAbs2Festgestellt` kennen kein Datum. Für Maßnahmen bis zum
1. Juli 2013 einschließlich antwortet sie `offen`: Der Text regelt diese Fälle nicht, sie bekommen also nicht die heutige Regel.

## Lesarten

* **Der 1. Juli 2013 selbst (§ 8 Abs 1).** Der Text sagt „nach diesem Zeitpunkt ergriffen“ und zugleich, dass das Gesetz an diesem Tag
  in Kraft tritt. Ob eine Maßnahme vom 1. Juli 2013 selbst erfasst ist, lässt der Wortlaut offen: `offen`.
* **Maßnahmen vor dem 1. Juli 2013.** Der Text regelt sie nicht ausdrücklich. Das Ergebnis ist `offen`, nicht `nein`.
* **Übergangsregel des § 8 Abs 5.** Bis zum Inkrafttreten der Verordnung nach § 3 Abs 4 dürfen Geschäfte „auch ohne Zulässigkeitserklärung“
  abgeschlossen werden, längstens bis 31. Dezember 2013. Für solche Maßnahmen entfällt die Verordnungsvoraussetzung (Z 3 des § 3 Abs 3)
  (Funktion `zulassungVerordnung`). Die Verordnung (Salzburger Finanzgeschäfte-Verordnung, 20000876, § 10 `LSB40018838`) „tritt mit 21. Dezember 2013 in Kraft“;
  für Maßnahmen bis zum 20. Dezember 2013 ist deshalb keine Zulässigkeitserklärung nötig. § 8 Abs 5 nennt „risikoaverse Finanzgeschäfte“;
  die Risikoaversion prüft `abs3` als Z 4.
* **§ 3 Abs 3 als Voraussetzungen.** „nur abschließen, wenn“ nennt notwendige Bedingungen. Alle vier Voraussetzungen erfüllt: `ja`
  (nicht entgegenstehend), ein sicher fehlender Punkt: `nein`, sonst `offen`. Ein `ja` bedeutet nicht, dass das Geschäft zulässig ist.
* **Übergang (§ 8 Abs 2).** Anschlussfinanzierungen (Rollierungen) und risikoreduzierende Absicherungen „können“ unter Z 1 bis 3 „entgegen
  § 3 Abs 1 bis 3“ vereinbart werden. Das ist eine Ausnahme, kein Verbot: Steht sie nicht zu (`uebergangAnschluss` ist `nein`), bleibt es
  bei § 3 (`abs2`, `abs3`).
  Die Fristen (31. Oktober 2013 für die Strategie, 31. Dezember 2016 für die Anpassung) sind Tatsachen; ein späterer Endtermin nach
  dem Schlussteil ist Teil der Strategie (Eingabe). Nach dem 31. Dezember 2016 bleibt Z 3 `offen`, weil ein späterer Endtermin
  nicht bekannt ist; fehlt die Art, Z 1 oder Z 2 sicher, ist das Ergebnis auch dann `nein`.
* **Der 31. Dezember 2016 war ein Samstag.** Ob der Endtermin dann auf Montag, 2. Jänner 2017, rückt, sagt der Text nicht. Das Modell
  verschiebt nichts; das ist offen.

## Rechtsprechung

Suche nach dem Titel laut Abfrage vom 1. Jänner 2027 (Justiz, Vwgh, Vfgh, Lvwg): kein Treffer. Zu § 3 Abs 2 und 3 und zu § 8 wurde kein
Rechtssatz gefunden, der über den Wortlaut hinausgeht.

## Befunde

* **Das Verbot des § 3 Abs 2 ist einfach, die Zulassung nicht (`SbgFinGebG.abs2`).** Ein derivatives Geschäft ohne Grundgeschäft oder
  eine Kreditaufnahme zur mittel- oder langfristigen Veranlagung ist sicher unzulässig (`nein`). Fehlen beide, ist das Verbot nicht
  erfüllt, aber das Geschäft ist damit noch nicht zulässig; § 3 Abs 3 bleibt zu prüfen.
* **Die Übergangsregel des § 8 Abs 5 ändert die Antwort für 2013 (`SbgFinGebG.abs3`).** Vor dem Inkrafttreten der Verordnung
  am 21. Dezember 2013 fehlt Z 3 nicht als Voraussetzung; danach ist sie notwendig.
* **Der Übergang nimmt nur Abs 1 bis 3 weg (`SbgFinGebG.uebergangAnschluss`).** Ohne die Art des Geschäfts (Anschluss oder Absicherung)
  gibt es kein Ergebnis `ja`.
* **Vor dem Stichtag 1. Juli 2013 fehlt eine Regel im Text (`SbgFinGebG.anwendbar`).** Die Funktionen antworten dort `offen`.

## Nicht modelliert

* § 1 (Ziele, Anwendungsbereich, Dritte im Namen des Rechtsträgers, Vorrang anderer Verfahrensvorschriften): Zweck und Zuordnung.
* § 2 (Begriffe Finanzgebarung, Finanzgeschäft, Rechtsträger): Begriffe, die den Anwendungsbereich umschreiben; keine Rechenregel.
* § 3 Abs 1 (risikoaverse Ausrichtung, Mindestmaß, Vorrang der Risikominimierung): Grundsatz, „insbesondere“ nennt keine Zahl.
* § 3 Abs 4 und 5 (Verordnung der Landesregierung, Zustimmung des Landtages): Verordnungsbefugnis; die Geschäftstypen sind Eingabe (Abs 3 Z 3).
* § 4 (strategische Jahresplanung), § 5 (Trennung der Aufbau- und Ablauforganisation, Entbindung durch Verordnung): Pflichten ohne Rechenregel.
* § 6 (jährlicher Bericht bis 31. Mai, Fassung LGBl Nr 71/2020): Frist ohne Regel für Wochenende oder Feiertag. Die nähere Regelung des
  Berichts steht in der Salzburger Finanzgebarungstransparenzverordnung 2020 (20001278), nicht gelesen.
* § 7 (Angelegenheiten des eigenen Wirkungsbereichs): Zuständigkeit.
* § 8 Abs 3 (Verweis: § 8 Abs 2 gilt sinngemäß für § 3 Abs 6, mit der Landesregierung oder dem Gemeinderat, der Gemeindevertretung
  oder der Verbandsversammlung an der Stelle des Koordinationskomitees): nicht modelliert.
* § 8 Abs 4 (entfallen durch LGBl Nr 71/2020): nicht mehr in Kraft.
* Verordnungen unter diesem Gesetz: die Salzburger Finanzgeschäfte-Verordnung (20000876) setzt die Geschäftstypen nach § 3 Abs 4 fest.
  Sie stellt weitere Voraussetzungen auf, etwa für derivative Geschäfte (§ 2: nur zur Absicherung eines Grundgeschäfts, Nominalbetrag und
  Laufzeit nicht darüber hinaus). Alle diese Voraussetzungen stecken in der Eingabe `geschaeftstypVerordnet`; sie sind nicht gerechnet.

-/

namespace AustrianLawLean.SbgFinGebG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 8 Abs 1: Das Gesetz ist auf Maßnahmen anzuwenden, die nach dem 1. Juli 2013 ergriffen werden. `stichtag` im Format JJJJMMTT.
`ja` nach dem 1. Juli 2013; am 1. Juli 2013 selbst und davor `offen` (Lesart, Kopf).
@key p8/abs1
-/
def anwendbar (stichtag : Nat) : Wertung :=
  if 20130701 < stichtag then ja else offen

/-- § 3 Abs 2 (Verbot, Tatbestand festgestellt): Der Abschluss eines derivativen Finanzinstruments ohne entsprechendes Grundgeschäft
oder die Aufnahme eines Kredits zum Zweck einer mittel- oder langfristigen Veranlagung ist unzulässig. Ist einer der beiden
Tatbestände gegeben (Tatsachen, Eingaben), ist das Verbot erfüllt.
@key p3/abs2
-/
def verbotNachAbs2Festgestellt (derivativOhneGrundgeschaeft kreditFuerVeranlagung : Bool) : Bool :=
  derivativOhneGrundgeschaeft || kreditFuerVeranlagung

/-- § 3 Abs 2 in der Antwort, für eine Maßnahme vom Datum `stichtag`: Steht das Verbot fest, ist das Ergebnis `nein`. Sonst steht dieser
Absatz nicht entgegen (`ja`); ob das Geschäft zulässig ist, entscheidet § 3 Abs 3 (`abs3`). Vor dem 1. Juli 2013 `offen`. Für
Anschlussfinanzierungen und Absicherungen kann § 8 Abs 2 eine Ausnahme geben (`uebergangAnschluss`).
@key p3/abs2
-/
def abs2 (stichtag : Nat) (derivativOhneGrundgeschaeft kreditFuerVeranlagung : Bool) : Wertung :=
  if anwendbar stichtag = ja then
    (if verbotNachAbs2Festgestellt derivativOhneGrundgeschaeft kreditFuerVeranlagung then nein else ja)
  else offen

/-- § 8 Abs 5 (Übergang bis 31. Dezember 2013): „Bis zum Inkrafttreten der Verordnung“ dürfen Geschäfte auch ohne Zulässigkeitserklärung
abgeschlossen werden. Die Verordnung trat am 21. Dezember 2013 in Kraft. Bis zum 20. Dezember 2013 ist Z 3 des § 3 Abs 3 daher nicht
Voraussetzung (`ja`); ab dann gilt die Zulassung durch die Verordnung (`geschaeftstypVerordnet`, Eingabe). Vor dem 1. Juli 2013 `offen`.
@key p8/abs5
-/
def zulassungVerordnung (stichtag : Nat) (geschaeftstypVerordnet : Wertung) : Wertung :=
  if anwendbar stichtag = ja then (if stichtag < 20131221 then ja else geschaeftstypVerordnet) else offen

/-- § 3 Abs 3 („darf ein Finanzgeschäft nur abschließen, wenn“, Z 1 bis 4, alle notwendig), für eine Maßnahme vom Datum `stichtag`.
Z 1 (öffentlicher Bedarf), Z 2 (bei Kredit: „anderweitige liquide Bedeckung fehlt“ oder bestmögliche Lösung, sonst nicht einschlägig),
Z 3 (`zulassungVerordnung`) und Z 4 (risikoaverse Nebenbedingungen) sind Wertungen oder Tatsachen. Ergebnis: `nein`, sobald eine
Voraussetzung sicher fehlt; `ja`, wenn alle erfüllt sind; sonst `offen`. Vor dem 1. Juli 2013 `offen`. Für Übergangsfälle kann
§ 8 Abs 2 eine Ausnahme geben (`uebergangAnschluss`). `geschaeftstypVerordnet` heißt: Geschäftstyp zugelassen und die weiteren
Voraussetzungen der Finanzgeschäfte-Verordnung erfüllt.
@key p3/abs3
@nicht-modelliert p3/abs1: Grundsatz der risikoaversen Finanzgebarung, Mindestmaß und Vorrang der Risikominimierung; „insbesondere“ nennt keine Zahl
@nicht-modelliert p3/abs4: Verordnung der Landesregierung über Geschäftstypen und weitere Voraussetzungen (Salzburger Finanzgeschäfte-Verordnung, 20000876); die zulässigen Geschäftstypen und die weiteren Voraussetzungen sind Eingabe in Z 3
@nicht-modelliert p3/abs5: Verfassungsbestimmung, Zustimmung des Landtages zu den Verordnungen; keine Rechenregel
-/
def abs3 (stichtag : Nat) (kreditaufnahme : Bool)
    (oeffentlicherBedarf liquideBedeckungOderBestmoeglich geschaeftstypVerordnet risikoavers : Wertung) : Wertung :=
  if anwendbar stichtag = ja then
    und (und oeffentlicherBedarf (if kreditaufnahme then liquideBedeckungOderBestmoeglich else ja))
      (und (zulassungVerordnung stichtag geschaeftstypVerordnet) risikoavers)
  else offen

/-- § 3 Abs 6 („nur abgeschlossen werden, wenn sie dem Abs 3 entsprechen“): Bei Unternehmen, an denen Rechtsträger „allein oder mit
anderen Rechtsträgern zu mehr als 50 %“ beteiligt sind (`beteiligungMehrAls50`, auch zusammen), gilt für Finanzgeschäfte außerhalb der ordentlichen Geschäftsgebarung des Unternehmens das Ergebnis des Abs 3
(`abs3Ergebnis`, Eingabe). Sonst steht Abs 6 nicht entgegen (`ja`).
@key p3/abs6
-/
def abs6 (beteiligungMehrAls50 ausserordentlich : Bool) (abs3Ergebnis : Wertung) : Wertung :=
  if beteiligungMehrAls50 && ausserordentlich then abs3Ergebnis else ja

/-- § 8 Abs 2 (Ausnahme „entgegen § 3 Abs 1 bis 3“ für Anschlussfinanzierungen und risikoreduzierende Absicherungen, für eine Maßnahme
vom Datum `stichtag`): Voraussetzung Art (Anschlussfinanzierung oder Absicherung eines bestehenden Geschäfts, Wertung), Z 1 (direkter
Zusammenhang mit einem vor dem 1. Jänner 2013 abgeschlossenen Geschäft, Wertung), Z 2 (Strategie bis 31. Oktober 2013 übermittelt,
Tatsache), Z 3 (Anpassung bis zum Endtermin, Wertung). Alle sind notwendig (`und`). Vor dem 1. Juli 2013 `offen`; nach dem 31. Dezember
2016 ist Z 3 `offen` (späterer Endtermin nach dem Schlussteil unbekannt), ein sicher fehlender anderer Punkt ergibt weiter `nein`.
@key p8/abs2
@nicht-modelliert p8/abs3: Sinngemäße Geltung von Abs 2 für § 3 Abs 6 mit Landesregierung oder Gemeinderat an der Stelle des Koordinationskomitees; nicht modelliert
@nicht-modelliert p8/abs4: Entfallen durch LGBl Nr 71/2020, nicht mehr in Kraft
-/
def uebergangAnschluss (stichtag : Nat) (art z1 : Wertung) (z2 : Bool) (z3 : Wertung) : Wertung :=
  if anwendbar stichtag = ja then
    und art (und z1 (und (ofBool z2) (if 20161231 < stichtag then offen else z3)))
  else offen

/-! ## Beispiele und Sätze -/

/-- Beispiele für § 3 Abs 2 nach dem Geltungsbeginn: ein derivatives Geschäft ohne Grundgeschäft ist verboten; ohne beide
Tatbestände steht § 3 Abs 2 nicht entgegen. -/
theorem sbgfingebg_abs2_beispiele :
    abs2 20240101 true false = nein ∧ abs2 20240101 false true = nein ∧ abs2 20240101 false false = ja := by decide

/-- Vor dem Geltungsbeginn ist § 3 Abs 2 nicht geregelt: `offen`, auch wenn ein Verbot vorläge. -/
theorem sbgfingebg_abs2_vor_geltung : abs2 20130701 true false = offen := by decide

/-- Für jede Maßnahme nach dem 1. Juli 2013 verbietet § 3 Abs 2 genau dann, wenn einer der beiden Tatbestände vorliegt. -/
theorem sbgfingebg_abs2_nein_genau_dann (st : Nat) (h : 20130701 < st) (d k : Bool) :
    abs2 st d k = nein ↔ (d = true ∨ k = true) := by
  have ha : anwendbar st = ja := by unfold anwendbar; simp [h]
  cases d <;> cases k <;> simp [abs2, verbotNachAbs2Festgestellt, ha]

/-- § 8 Abs 5: Bis zum 20. Dezember 2013 fehlt Z 3 nicht; ab dem 21. Dezember 2013 gilt die Verordnung. -/
theorem sbgfingebg_zulassung_uebergang :
    zulassungVerordnung 20131001 nein = ja ∧ zulassungVerordnung 20131220 nein = ja ∧
      zulassungVerordnung 20131221 nein = nein ∧ zulassungVerordnung 20130701 nein = offen := by decide

/-- Beispiele für § 3 Abs 3: alle Voraussetzungen erfüllt; eine Kreditaufnahme mit offener Z 2; eine Z 1 sicher nicht erfüllt. -/
theorem sbgfingebg_abs3_beispiele :
    abs3 20240101 false ja ja ja ja = ja ∧ abs3 20240101 false ja ja ja nein = nein ∧
      abs3 20240101 true ja offen ja ja = offen := by decide

/-- Kreditaufnahme ohne fehlende Bedeckung und ohne bestmögliche Lösung (Z 2 sicher nicht erfüllt) verletzt § 3 Abs 3. -/
theorem sbgfingebg_abs3_kredit_nein :
    abs3 20240101 true ja nein ja ja = nein := by decide

/-- Übergangsfall vor dem Inkrafttreten der Verordnung: Z 3 fehlt nicht, daher `ja`, obwohl die Verordnung sicher nicht erfüllt ist. -/
theorem sbgfingebg_abs3_uebergang_2013 :
    abs3 20131001 false ja ja nein ja = ja ∧ abs3 20140101 false ja ja nein ja = nein := by decide

/-- § 3 Abs 6: Ein außerordentliches Geschäft eines Unternehmens, das der Rechtsträger zu mehr als 50 % hält, folgt dem Abs 3;
ein ordentliches nicht. -/
theorem sbgfingebg_abs6_beispiele :
    abs6 true true nein = nein ∧ abs6 true false nein = ja ∧ abs6 false true nein = ja := by decide

/-- Vor dem 1. Juli 2013 ist § 3 Abs 3 nicht geregelt (`offen`), auch bei sicher fehlender Voraussetzung. -/
theorem sbgfingebg_abs3_vor_geltung : abs3 20130630 false nein ja ja ja = offen := by decide

/-- Vor dem 1. Juli 2013 ist die Anwendung nicht geregelt (`offen`), am Tag selbst auch. Erst danach gilt das Gesetz. -/
theorem sbgfingebg_anwendbar_beispiele :
    anwendbar 20130630 = offen ∧ anwendbar 20130701 = offen ∧ anwendbar 20130702 = ja := by decide

/-- Vor dem Stichtag gibt es keine Anwendung im Sinn von `ja`. -/
theorem sbgfingebg_anwendbar_nicht_vor_stichtag (e : Nat) (h : e ≤ 20130701) :
    anwendbar e ≠ ja := by
  have hn : ¬ (20130701 < e) := by omega
  simp [anwendbar, hn]

/-- Übergang: Nur wenn Art, Zusammenhang und Zulassung stehen, ist die Anschlussfinanzierung zugelassen. Fehlt die Strategie-Frist,
ist es `nein`, auch nach dem 31. Dezember 2016; sind die übrigen Punkte erfüllt, bleibt es dann `offen`. -/
theorem sbgfingebg_uebergang_beispiele :
    uebergangAnschluss 20140101 ja ja true ja = ja ∧ uebergangAnschluss 20140101 ja ja false ja = nein ∧
      uebergangAnschluss 20140101 offen ja true offen = offen ∧ uebergangAnschluss 20240101 ja ja true ja = offen ∧
      uebergangAnschluss 20240101 ja ja false ja = nein := by decide

end AustrianLawLean.SbgFinGebG
