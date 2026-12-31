import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermark, Patientinnen- und Pflegeombudsschaft (RIS-Titel mit Schrägstrich nach Patientinnen): Geltungsbereich, Sprechstunden, Abberufung, Strafe (§ 1, § 2 Abs 1 und 4a, § 3 Abs 7, § 4a)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20000303 (Steiermark, RIS-Titel mit Schrägstrich nach Patientinnen, dann Patienten- und Pflegeombudsschaft). Wortlaut: RIS, Fassung in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026).

**Fassungen** (je nach den Anmerkungen des RIS; der Stichtag der Funktion steht im Geltungsbeginn):
- § 1 (`LST40023377`) seit 21. März 2019 (LGBl. Nr. 23/2019); frühere Fassung 2009 bis 2019 nicht verglichen.
- § 2 Abs 4a (`LST40031552`): eingefügt mit LGBl. Nr. 23/2019, in Kraft am 21. März 2019 (§ 6 Abs 8). Abs 4 wurde 2024 geändert (LGBl. Nr. 110/2023),
  das betrifft die Funktion nicht.
- § 3 Abs 7 (`LST40034833`): eingefügt mit LGBl. Nr. 5/2010 (30. Jänner 2010); die Z 4 gilt in dieser Fassung seit 1. Jänner 2014
  (LGBl. Nr. 87/2013, § 6 Abs 5). Stichtag der Funktion: 1. Jänner 2014.
- § 4a (`LST40004799`): eingefügt mit LGBl. Nr. 21/2009, in Kraft am 7. Februar 2009 (§ 6 Abs 1).

**Zählweise.** Die Sprechstunden-Frist „spätestens 14 Tage im Voraus“ wird so gerechnet: Wer am Tag `ankuendigung` ankündigt, hält die Frist
für einen Termin am Tag `ankuendigung + 14 Tage` ein. Der Tag der Ankündigung zählt nicht mit. Das ist eine Lesart, der Text sagt nur
„14 Tage im Voraus“.

## Rechtsprechung

Suche nach dem Titel ‚Patientinnen … Pflegeombudsschaft‘ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Stand 31. Dezember 2026).

## Geltungsbeginn

Jede Funktion mit Tag gibt `offen`, wenn der Tag des Vorgangs vor dem Stichtag liegt: 21. März 2019 für § 1 und § 2 Abs 4a, 1. Jänner 2014
für § 3 Abs 7, 7. Februar 2009 für § 4a. Die Eingabe der Funktion ist der Tag des Vorgangs.

## Befunde

* **Die Ombudsschaft ist für vier Gruppen da, nicht für alle Gesundheitsberufe** (`aufgabeZustaendig`): Krankenanstalten, Pflegeeinrichtungen,
  mobile Dienste (nur die nicht stationären) und freiberuflich tätige Angehörige der Gesundheitsberufe, ohne Tierärzte. Eine nicht genannte
  Stelle ist `offen`: der Text zählt die Gruppen auf, ein Umkehrschluss auf `nein` ist nicht gesichert.
* **Offensichtlich mutwillige Anbringen sind ausgenommen** (§ 2 Abs 1): `aufgabeZustaendig` verneint sie.
* **Die Frist für Sprechstunden ist eine Vorlaufzeit** (`sprechstundeRechtzeitig`): Ob ein Wochenende oder Feiertag den Tag verschiebt, sagt der
  Text nicht; die Funktion nimmt keine Verschiebung an (Lesart).
* **Ein wichtiger Grund ist eine Befugnis, keine Pflicht** (`abberufungWichtigerGrund`): Die Landesregierung „hat das Recht“ abzuberufen;
  `ja` heißt, dass die Abberufung zulässig wäre, nicht dass sie erfolgt. Stehen alle vier Gründe `nein`, bleibt die Antwort `offen`, weil
  die Liste mit „wenn“ beginnt und andere wichtige Gründe nicht ausschließt.
* **Die Strafe ist eine Obergrenze** (`strafrahmenSteht`): „bis zu 5000 Euro“, also höchstens 500 000 Cent; der Betrag selbst ist nicht
  festgelegt. Die allgemeine Untergrenze der Geldstrafe nach dem VStG ist nicht gerechnet.
* **Träger mobiler Dienste sind in § 2 Abs 4 nicht genannt** (möglicher Textfehler, offen): § 4a verweist für sie auf die Informationspflicht,
  § 2 Abs 4 nennt aber nur Krankenanstalten, Pflegeeinrichtungen und Organe. Für sie (`mobil`) gibt `strafbarkeit` höchstens `offen`.
* **Ohne nachweisliche Aufforderung keine Verwaltungsübertretung** (`strafbarkeit`, `beispiel_stmk_ombud_strafe`): Rechtsträger, Betreiber und Träger
  mobiler Dienste müssen trotz Aufforderung mit angemessener Frist die Informationspflicht nach § 2 Abs 4 nicht erfüllt haben. Die Strafe
  befreit nicht von der Pflicht (§ 4a Abs 2), das ist keine Rechenregel.

## Nicht modelliert

* § 1 Abs 2 bis 4: Begriffe der Krankenanstalt (StKAG 2012), der Pflegeeinrichtung (Pflegeheimgesetz 2003) und der mobilen Dienste
  (Sozialhilfegesetz): als Eingaben `definiert` (Tatsache) bei `aufgabeZustaendig`.
* § 2 Abs 1 Z 1 bis 4, Abs 2, Abs 3, Abs 4, Abs 4a Z 1, Abs 5 und § 2a: Aufgaben, Auskunft, Volksanwaltschaft, Datenverarbeitung,
  Betretungsrecht, Zusammenarbeit (Befugnisse ohne Rechenregel).
* § 2 Abs 4a Z 2: die Pflicht, Räume unentgeltlich zur Verfügung zu stellen, und „im erforderlichen Ausmaß“ die Sprechstunden.
* § 3 Abs 1 bis 6: Bestellung, Funktionsdauer von fünf Jahren, Ausschreibung, Voraussetzungen, Weisungsfreiheit, Geheimhaltung
  (Organisation).
* § 3 Abs 7 Z 1 bis 3: Wegfall der Voraussetzungen, gröbliche Pflichtverletzung, gesundheitliche Gründe, als Eingaben (Wertungen).
* § 4: Tätigkeitsbericht „alle zwei Jahre“, ohne festen Tag, keine Rechenregel.
* § 4a: Die Verfolgungsverjährung und die Strafbemessung nach dem VStG sind nicht gerechnet (eigene allgemeine Regeln).
* § 4b und § 5 bis § 6: Geschlechterbezeichnungen, Inkrafttreten, Novellen (keine Rechenregel außer den Stichtagen oben).

-/

-- Modultabelle: §§ 1, 2 Abs 1 und 4a, 3 Abs 7, 4a Steiermark, Patientinnen- und Pflegeombudsschaft (Geltung, Sprechstunden, Abberufung, Strafe) | `strafbarkeit`, `beispiel_sprechstunde`

namespace AustrianLawLean.StmkPPOG.Vertretung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Stichtag der Fassung von § 1 und § 2 Abs 4a (LGBl. Nr. 23/2019): 21. März 2019. -/
def stichtagGeltung : Datum := ⟨2019, 3, 21⟩

/-- Stichtag der Fassung von § 3 Abs 7 (Z 4 seit LGBl. Nr. 87/2013): 1. Jänner 2014. -/
def stichtagLeitung : Datum := ⟨2014, 1, 1⟩

/-- Stichtag für § 4a (LGBl. Nr. 21/2009): 7. Februar 2009. -/
def stichtagStrafe : Datum := ⟨2009, 2, 7⟩

/-- Die Stellen, die § 1 Abs 1 nennt, und die Stellen, die keine Nennung haben. -/
inductive Stelle where
  /-- Krankenanstalt (§ 1 Abs 2 in Verbindung mit dem StKAG 2012). -/
  | krankenanstalt
  /-- Pflegeeinrichtung nach dem Steiermärkischen Pflegeheimgesetz 2003 (§ 1 Abs 3). -/
  | pflegeeinrichtung
  /-- Mobiler Dienst nach dem Sozialhilfegesetz (§ 1 Abs 4), nur wenn er nicht stationär erbracht wird. -/
  | mobilerDienst
  /-- Freiberuflich tätige Angehörige von Gesundheitsberufen (§ 1 Abs 1 Z 4), ohne Tierärzte. -/
  | freiberuflich
  /-- Tierärzte (von § 1 Abs 1 Z 4 ausgenommen). -/
  | tieraerzt
  /-- Eine Stelle, die § 1 Abs 1 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Geltungsbereich nach § 1 Abs 1 bis 4 für eine Stelle. Die Tatsache `definiert` sagt, ob die Stelle den Begriff der Abs 2 bis 4 erfüllt;
`stationaer` sagt, ob ein mobiler Dienst stationär erbracht wird. Freiberufliche Angehörige von Gesundheitsberufen fallen unter Z 4
ohne Tierärzte. Eine nicht genannte Stelle ist `offen` (kein Umkehrschluss aus der Aufzählung). Stelle: § 1 Abs 1 bis 4. -/
def geltung (d : Datum) (s : Stelle) (definiert stationaer : Wertung) : Wertung :=
  if Datum.lt d stichtagGeltung then .offen
  else match s with
    | .krankenanstalt => definiert
    | .pflegeeinrichtung => definiert
    | .mobilerDienst => Wertung.und definiert (Wertung.nicht stationaer)
    | .freiberuflich => .ja
    | .tieraerzt => .nein
    | .andere => .offen

/-- Aufgaben nach § 2 Abs 1: Die Ombudsschaft nimmt die Aufgaben für die Personen nach § 1 wahr, „ausgenommen im Fall offensichtlich
mutwilliger Anbringen“ (`mutwillig`). Liegt der Geltungsbereich vor und ist das Anbringen nicht mutwillig, ist die Antwort `ja`.
Stelle: § 2 Abs 1 und § 1. -/
def aufgabeZustaendig (d : Datum) (s : Stelle) (definiert stationaer mutwillig : Wertung) : Wertung :=
  if Datum.lt d stichtagGeltung then .offen
  else Wertung.und (geltung d s definiert stationaer) (Wertung.nicht mutwillig)

/-- **Beispiel (Aufgaben):** Ein offensichtlich mutwilliges Anbringen ist ausgenommen; vor dem Stichtag bleibt es `offen`. -/
example : aufgabeZustaendig ⟨2026, 12, 29⟩ .krankenanstalt .ja .nein .nein = .ja ∧
    aufgabeZustaendig ⟨2026, 12, 29⟩ .krankenanstalt .ja .nein .ja = .nein ∧
    aufgabeZustaendig ⟨2019, 3, 20⟩ .krankenanstalt .ja .nein .ja = .offen := by
  decide +kernel

/-- Frist für die Ankündigung von Sprechstunden in Pflegeeinrichtungen (§ 2 Abs 4a Z 2): „spätestens 14 Tage im Voraus“ bekannt geben.
Die Ankündigung am Tag `ankuendigung` ist rechtzeitig, wenn der Termin `termin` nicht vor dem Tag `ankuendigung + 14 Tage` liegt.
Vor dem Stichtag `offen`. Stelle: § 2 Abs 4a Z 2 (Zählweise siehe Kopf). -/
def sprechstundeRechtzeitig (ankuendigung termin : Datum) : Wertung :=
  if Datum.lt ankuendigung stichtagGeltung then .offen
  else if Datum.le (Datum.plusTage ankuendigung 14) termin then .ja else .nein

/-- Abberufung nach § 3 Abs 7: „Ein wichtiger Grund liegt vor, wenn“ (1) die Voraussetzungen nachträglich weggefallen sind (`wegfall`),
(2) gröblich oder wiederholt gegen Pflichten verstoßen wird (`groblich`), (3) die Funktion aus gesundheitlichen Gründen nicht mehr ausgeübt
werden kann (`gesundheit`), (4) rechtskräftig eine Disziplinarstrafe oder eine gerichtlich zuständige Strafe verhängt wurde (`strafe`).
Der Begriff `wegfall` umfasst auch das nachträgliche Bekanntwerden des Fehlens (Z 1), `groblich` auch ein mit der Stellung unvereinbares Verhalten (Z 2). Ein `ja` bei einem Grund heißt: die Abberufung wäre zulässig (Befugnis). Ohne `ja` bleibt die Antwort `offen`. Vor dem Stichtag `offen`.
Stelle: § 3 Abs 7 Z 1 bis 4. -/
def abberufungWichtigerGrund (d : Datum) (wegfall groblich gesundheit strafe : Wertung) : Wertung :=
  if Datum.lt d stichtagLeitung then .offen
  else match Wertung.oder wegfall (Wertung.oder groblich (Wertung.oder gesundheit strafe)) with
    | .ja => .ja
    | _ => .offen

/-- Die Strafbarkeit nach § 4a Abs 1: Rechtsträger von Krankenanstalten, Betreiber von Pflegeeinrichtungen oder Träger mobiler Dienste
(`traeger`) verletzen ihre Informationspflicht nach § 2 Abs 4 (`informationspflichtVerletzt`) trotz einer nachweislichen Aufforderung
mit angemessener Fristsetzung (`trotzAufforderung`). Diese drei Eingaben müssen `ja` sein. Für Träger mobiler Dienste (`mobil`)
nennt § 2 Abs 4 keine Pflicht; dann ist das Ergebnis höchstens `offen`. Vor dem Stichtag `offen`.
Stelle: § 4a Abs 1. -/
def strafbarkeit (d : Datum) (traeger mobil informationspflichtVerletzt trotzAufforderung : Wertung) : Wertung :=
  if Datum.lt d stichtagStrafe then .offen
  else Wertung.und (Wertung.und traeger (Wertung.und informationspflichtVerletzt trotzAufforderung))
    (match mobil with | .nein => .ja | _ => .offen)

/-- Höchstbetrag der Geldstrafe nach § 4a Abs 1 („bis zu 5000 Euro“), in Cent. -/
def hoechststrafeCent : Nat := 500000

/-- Der Strafrahmen: Ein Betrag bis 5 000 Euro liegt im Rahmen (`ja`), ein höherer Betrag nicht (`nein`). Vor dem Stichtag `offen`.
Stelle: § 4a Abs 1. -/
def strafrahmenSteht (d : Datum) (betragCent : Nat) : Wertung :=
  if Datum.lt d stichtagStrafe then .offen
  else if betragCent ≤ hoechststrafeCent then .ja else .nein

/-- **Beispiel (Sprechstunde):** Wer am 1. März 2027 ankündigt, hält die Frist für einen Termin am 15. März 2027 ein (`ja`); für den
14. März 2027 ist sie verfehlt (`nein`). -/
theorem beispiel_sprechstunde :
    sprechstundeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
      sprechstundeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Abberufung):** Eine rechtskräftig verhängte Disziplinarstrafe nach Z 4 macht die Abberufung zulässig (`ja`). Liegt keiner
der vier Gründe vor, bleibt die Antwort `offen` und wird nicht zu `nein`. -/
theorem beispiel_abberufung :
    abberufungWichtigerGrund ⟨2026, 12, 29⟩ .nein .nein .nein .ja = .ja ∧
      abberufungWichtigerGrund ⟨2026, 12, 29⟩ .nein .nein .nein .nein = .offen := by
  decide +kernel

/-- **Beispiel (Strafe):** Ohne nachweisliche Aufforderung gibt es keine Verwaltungsübertretung (`nein`). Mit allen Voraussetzungen ist
sie gegeben (`ja`). Ein Betrag von 5 000 Euro liegt im Rahmen, 5 000,01 Euro nicht. -/
theorem beispiel_stmk_ombud_strafe :
    strafbarkeit ⟨2026, 12, 29⟩ .ja .nein .ja .nein = .nein ∧
      strafbarkeit ⟨2026, 12, 29⟩ .ja .nein .ja .ja = .ja ∧
      strafbarkeit ⟨2026, 12, 29⟩ .ja .ja .ja .ja = .offen ∧
      strafrahmenSteht ⟨2026, 12, 29⟩ 500000 = .ja ∧
      strafrahmenSteht ⟨2026, 12, 29⟩ 500001 = .nein := by
  decide +kernel

/-- Eine Verwaltungsübertretung nach § 4a Abs 1 setzt voraus, dass die Aufforderung erfolgt ist: Fehlt sie (`nein`), ist die Strafbarkeit
verneint, auch wenn Rechtsträger und Pflichtverletzung feststehen. -/
theorem ohne_aufforderung_keine_strafe (d : Datum) (traeger mobil pflicht : Wertung)
    (hs : Datum.lt d stichtagStrafe = false) :
    strafbarkeit d traeger mobil pflicht .nein = .nein := by
  unfold strafbarkeit
  simp only [hs, Bool.false_eq_true, ite_false]
  cases traeger <;> cases mobil <;> cases pflicht <;> rfl

/-- **Beispiel (Geltung):** Eine Krankenanstalt ist nach § 1 Abs 1 Z 1 erfasst, ein Tierarzt nicht, ein mobiler Dienst nur, wenn er nicht
stationär erbracht wird. Vor dem 21. März 2019 bleibt es `offen`. -/
theorem beispiel_stmk_ombud_geltung :
    geltung ⟨2026, 12, 29⟩ .krankenanstalt .ja .nein = .ja ∧
      geltung ⟨2026, 12, 29⟩ .tieraerzt .ja .nein = .nein ∧
      geltung ⟨2026, 12, 29⟩ .mobilerDienst .ja .ja = .nein ∧
      geltung ⟨2019, 3, 20⟩ .krankenanstalt .ja .nein = .offen := by
  decide +kernel

end AustrianLawLean.StmkPPOG.Vertretung
