import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Elektronischer Eltern-Kind-Pass: Schließung und Löschung, Rechte, Kosten, Übergang (§§ 3, 4, 5, 7, 9, 12, 13 EKPG)

Quelle: eEltern-Kind-Pass-Gesetz (EKPG), BGBl. I Nr. 82/2023, zuletzt BGBl. I Nr. 62/2026, Gesetzesnummer 20012320, RIS,
geltende Fassung vom 13. Dezember 2026, CC BY 4.0: § 3 (`NOR40274995`, seit 1. 10. 2026), § 4 (`NOR40280230`, seit
1. 10. 2026, Abs 4a ab 1. 3. 2029), § 5 (`NOR40280232`), § 7 (`NOR40280233`), § 9 (`NOR40254558`), § 12 (`NOR40280235`),
§ 13 (`NOR40280236`). Das Modul baut auf `EKPG.Untersuchungsprogramm` (Zeitfenster der Untersuchungen) auf.

Zitate:
* **§ 3 Abs 1 EKPG:** „Die gemäß § 2 vorgesehenen ärztlichen Untersuchungen sind von den Trägern der gesetzlichen
  Krankenversicherung durchzuführen, und zwar 1. bei Personen, die in der gesetzlichen Krankenversicherung pflichtversichert
  oder freiwillig versichert sind, vom Träger dieser Krankenversicherung […]; 2. bei Personen, für die als Angehörige ein
  Anspruch auf Leistungen der gesetzlichen Krankenversicherung besteht, von dem Versicherungsträger, gegen den sich dieser
  Leistungsanspruch richtet; 3. bei allen übrigen Personen von der Österreichischen Gesundheitskasse.“
* **§ 3 Abs 5 EKPG:** „Die Kosten für die gemäß § 2 vorgesehenen ärztlichen Untersuchungen und für das Gesundheitsgespräch,
  sofern dieses von Gesundheitsdiensteanbietern gemäß § 2 Abs. 3 Z 1 durchgeführt wird, sind für die im Abs. 1 Z 3 genannten
  Personen zur Gänze vom Ausgleichsfonds für Familienbeihilfen zu tragen; für die in Abs. 1 Z 1 bis 2 genannten Personen sind
  die Untersuchungskosten zu zwei Dritteln vom Ausgleichsfonds für Familienbeihilfen und zu einem Drittel von den Trägern der
  gesetzlichen Krankenversicherung zu tragen. […] Der vom Ausgleichsfonds für Familienbeihilfen zu leistende Kostenersatz kann
  pauschaliert werden.“
* **§ 3 Abs 7 EKPG:** „Die Kosten für das Gesundheitsgespräch, sofern dieses von Gesundheitsdiensteanbietern gemäß § 2 Abs. 3
  Z 3 durchgeführt wird und die Beratungen sind zu zwei Dritteln vom Ausgleichsfonds für Familienbeihilfen und zu einem
  Drittel von den Trägern der gesetzlichen Krankenversicherung zu tragen.“ **Abs 7a:** „Das Gesundheitsgespräch kann wahlweise
  bei einem Gesundheitsdiensteanbieter gemäß § 2 Abs. 3 Z 1 oder Z 3 durchgeführt werden.“ **Abs 8:** „Die Kosten für Betrieb
  und Wartung des eEKP sind zu zwei Dritteln vom Ausgleichsfonds für Familienbeihilfen und zu einem Drittel von den Trägern der
  gesetzlichen Krankenversicherung zu tragen.“
* **§ 4 Abs 7 EKPG:** „Der eEKP des Kindes ist automatisiert zehn Tage nach Ablauf des Zeitraums, in dem die neunte
  Kindesuntersuchung durchgeführt werden kann, zu schließen. Die im eEKP des Kindes gespeicherten Daten sind […] 30 Jahre nach
  Ablauf des Zeitraums, in dem die neunte Kindesuntersuchung durchgeführt werden kann, zu löschen.“
* **§ 4 Abs 8 EKPG:** „Der eEKP der Schwangeren ist automatisiert 83 Tage nach der Geburt des Kindes zu schließen. Wird keine
  Geburt erfasst, so ist der eEKP der Schwangeren automatisiert 83 Tage nach dem errechneten Geburtstermin zu schließen. […] Die
  im eEKP der Schwangeren gespeicherten Daten sind […] 30 Jahre nach Geburt des Kindes, oder sofern keine Geburt erfasst wird,
  30 Jahre nach errechnetem Geburtstermin zu löschen.“
* **§ 5 Abs 6 Z 4 EKPG:** „[…] ist sicherzustellen, dass Gesundheitsdiensteanbieter auf die Daten der Schwangeren und des
  Kindes ab Überprüfung der eindeutigen Identität nur eine Woche Zugriff haben.“
* **§ 7 Abs 4 EKPG:** „Sobald der Personenbezug für die Zwecke des Abs. 1 und 2 nicht mehr erforderlich ist, spätestens jedoch
  50 Jahre nach der Speicherung, sind die Daten zu anonymisieren.“
* **§ 9 Abs 1 und 2 EKPG:** „(1) Liegt die erforderliche Entscheidungsfähigkeit (§ 24 Abs. 2 des Allgemeinen bürgerlichen
  Gesetzbuches […]) vor, sind die das Kind betreffende Rechte vom Kind selbst wahrzunehmen. (2) Die für die Wahrnehmung der
  Rechte erforderliche Entscheidungsfähigkeit wird im Zweifel ab Vollendung des 14. Lebensjahres (mündige Minderjährige)
  vermutet.“
* **§ 12 EKPG:** „[…] treten in Kraft: 1. § 6 Abs. 1 mit 1. Jänner 2028, 2. § 4 Abs. 1, § 8 Abs. 1 und § 11 samt Überschrift
  mit 30. Juni 2023, 3. § 4 Abs. 4a mit 1. März 2029, 4. alle übrigen Bestimmungen mit 1. Oktober 2026.“
* **§ 13 Abs 1 EKPG:** „Ab dem 1. Oktober 2027 sind die nach diesem Bundesgesetz zu speichernden Daten zu Schwangerschaften,
  die ab diesem Tag ärztlich festgestellt werden und den daraus hervorgehenden Kindern sowie die Daten zu Kindern, die ab dem
  1.März 2028 geboren werden ausschließlich im eEKP zu dokumentieren. Mittels Verordnung […] können davon abweichend für
  bestimmte Regionen frühere Verpflichtungstermine (Pilotphasen) festgelegt werden. […]“

## Rechtsprechung

Abgefragt (RIS, Justiz, 13. 12. 2026): `ris.py judikatur "EKPG"` (0 Treffer, das Gesetz gilt seit 1. 10. 2026; zu den
Untersuchungen siehe `EKPG.Untersuchungsprogramm`). Zur Entscheidungsfähigkeit Minderjähriger (§ 24 Abs 2 ABGB) wurde nicht
gesondert abgefragt; das Modul trifft dazu keine Aussage über den ABGB-Begriff selbst (Wertung als Eingabe).

## Lesarten und Annahmen des Modells

* **Fristen in Tagen und Jahren:** „zehn Tage nach Ablauf des Zeitraums“, „83 Tage nach der Geburt“ und „30 Jahre nach“
  rechnet das Modell als Datum plus 10 bzw. 83 Tage (`Datum.plusTage`) und plus 30 Jahre (`Datum.plusJahre`, Klemmregel für
  den 29. Februar); der Geburtstag bzw. der letzte Tag des Zeitraums zählt nicht mit. Der Schließungs- bzw. Löschtag
  selbst gilt als der Tag, an dem geschlossen ist (Lesart; das Gesetz sagt „ist zu schließen“).
* **„Ablauf des Zeitraums, in dem die neunte Kindesuntersuchung durchgeführt werden kann“** ist das Ende des 62.
  Lebensmonats (`Untersuchungsprogramm.k9`, Lesarten zu Lebensmonaten dort).
* **Zugriff „nur eine Woche“** (§ 5 Abs 6 Z 4): vom Tag der Überprüfung bis zum 7. Tag danach (Lesart; Uhrzeiten kennt das
  Modell nicht).
* **Rundung der Kostenteilung:** das Gesetz sagt nichts über den Rest bei der Teilung in Drittel (und lässt Pauschalierung
  zu); das Modell rundet den Anteil des Ausgleichsfonds ab, der Rest trägt der Krankenversicherungsträger (Lesart).
* **Entscheidungsfähigkeit:** die Vermutung ab dem vollendeten 14. Lebensjahr (Beginn des Geburtstages, § 903 ABGB, wie in
  `Datum.vollendetAmAnfang`) gilt „im Zweifel“: eine festgestellte Entscheidungsfähigkeit geht vor, die Vermutung greift nur
  bei offener Wertung. Wer unter 14 ist und dessen Entscheidungsfähigkeit offen ist, bleibt offen (keine Vermutung für oder
  gegen).

## Befunde

* Die Schließung des eEKP der Schwangeren liegt am 83. Tag nach der Geburt, Löschung 30 Jahre danach; der eEKP des Kindes wird
  zehn Tage nach dem Ende des 62. Lebensmonats geschlossen und noch nach den Pflichtfenstern der Untersuchungen 1 bis 5 genutzt
  (`schliessung_kind_gleich_fenster_k9`, `kind_ekp_offen_bis_zur_fuenften`, `schwangere_ekp_grenzen`; die beiden letzten Sätze rechnen je ein Geburtsdatum durch, ihre
  Aussagen gelten nicht als allgemeine Sätze, `schliessung_kind_gleich_fenster_k9` gilt per Definition).
* Ob der Ausgleichsfonds alles trägt, hängt für nicht (mit)versicherte Personen vom Leistungserbringer ab: bei ärztlichen
  Untersuchungen ganz, bei Hebammenberatungen nur zu zwei Dritteln (`fonds_vollstaendig_nur_aerztlich_gruppe3`,
  `kostenteilung_summe`).
* Die Verpflichtung, ausschließlich elektronisch zu dokumentieren, knüpft für ein Kind an zwei voneinander unabhängige
  Tatsachen: Feststellung der Schwangerschaft ab 1. 10. 2027 oder Geburt ab 1. 3. 2028 (`kind_nur_eekp_zwei_wege`).

## Nicht modelliert

* Datenarten und Zugriffsberechtigungen (§ 5 Abs 3), Rollen und Datensicherheit (§ 5 Abs 6 Z 1 bis 3), gemeinsame
  Verantwortliche (§ 5 Abs 1), Auswertungen und Statistik (§ 7 Abs 1 bis 3), Rechte nach § 8 (Auskunft, Sperre, Erinnerung),
  Nicht-Diskriminierung (§ 10), Umsetzung (§ 11), Pilotphasen mit früheren Verpflichtungsterminen (§ 13 Abs 1 Satz 2, die
  Verordnung wurde nicht gesucht), Wahlrecht zwischen Papierpass und eEKP für bereits geborene Kinder (§ 13 Abs 2).
* Frühere Schließung des eEKP nach dem Tod der Schwangeren oder des Kindes (§ 4 Abs 6) und bei vorzeitiger Beendigung der
  Schwangerschaft (§ 4 Abs 8 Satz 3): `schwangereEkpOffen` und `kindEkpOffen` zeigen nur die Fristen nach § 4 Abs 7 und Abs 8
  Satz 1 und 2.
* Gesamtverträge (§ 3 Abs 3 und 4), Krankenfürsorgeeinrichtungen (§ 3 Abs 6), mehrfache Krankenversicherung (§ 3 Abs 1 Z 1).
* Der Inhalt der Anlagen 1 bis 3 (besondere Befunde, Daten an das Kompetenzzentrum KBG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EKPG.Datenhaltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.EKPG.Untersuchungsprogramm.Kindesuntersuchung

/-! ## Schließung und Löschung (§ 4 Abs 7 und 8) -/

/-- Auf welchen Tag bezieht sich die Frist des § 4 Abs 8 EKPG: die erfasste Geburt, sonst der errechnete Geburtstermin. -/
inductive Bezug where
  /-- Die Geburt wurde erfasst (Geburtsdatum des Kindes). -/
  | geburt (tag : Datum)
  /-- Keine Geburt erfasst: errechneter Geburtstermin. -/
  | errechneterTermin (tag : Datum)
  deriving DecidableEq, Repr

/-- Der Bezugstag der Fristen des § 4 Abs 8 EKPG. -/
def Bezug.tag : Bezug → Datum
  | .geburt d => d
  | .errechneterTermin d => d

/-- § 4 Abs 8 Satz 1 und 2 EKPG: Tag der Schließung des eEKP der Schwangeren (83 Tage nach der Geburt bzw. dem
    errechneten Geburtstermin; Lesart: Bezugstag plus 83 Tage). -/
def schliessungSchwangere (b : Bezug) : Datum := Datum.plusTage b.tag 83

/-- § 4 Abs 8 Satz 4 EKPG: Tag der Löschung der Daten der Schwangeren (30 Jahre nach Geburt bzw. errechnetem
    Geburtstermin; Lesart: Bezugstag plus 30 Jahre). -/
def loeschungSchwangere (b : Bezug) : Datum := Datum.plusJahre b.tag 30

/-- § 4 Abs 7 Satz 1 EKPG: Tag der Schließung des eEKP des Kindes: zehn Tage nach dem letzten Tag des Zeitraums, in dem
    die neunte Kindesuntersuchung durchgeführt werden kann (Ende des 62. Lebensmonats). -/
def schliessungKind (geb : Datum) : Datum := Datum.plusTage (fensterEnde geb k9.fenster) 10

/-- § 4 Abs 7 Satz 2 EKPG: Tag der Löschung der Daten des Kindes: 30 Jahre nach dem Ende des Zeitraums der neunten
    Kindesuntersuchung (Lesart: Plus 30 Jahre). -/
def loeschungKind (geb : Datum) : Datum := Datum.plusJahre (fensterEnde geb k9.fenster) 30

/-- Ist der eEKP des Kindes (Geburt `geb`) am Tag `tag` noch offen, das heißt, der Schließungstag ist noch nicht
    erreicht (Lesart: am Schließungstag selbst ist er geschlossen)? -/
def kindEkpOffen (geb tag : Datum) : Bool := Datum.lt tag (schliessungKind geb)

/-- Ist der eEKP der Schwangeren am Tag `tag` noch offen (Lesart wie beim Kind)? -/
def schwangereEkpOffen (b : Bezug) (tag : Datum) : Bool := Datum.lt tag (schliessungSchwangere b)

/-- **Satz (§ 4 Abs 7, Zusammenhang mit § 12 EKPUV):** Der Schließungstag des eEKP des Kindes ist per Definition zehn Tage
    nach dem Ende des Fensters der neunten Kindesuntersuchung; die neunte Untersuchung ist nicht Voraussetzung für das
    Kinderbetreuungsgeld (`freiwillige_nicht_pflicht`), bestimmt aber die Dauer des eEKP. -/
theorem schliessung_kind_gleich_fenster_k9 (geb : Datum) :
    schliessungKind geb = Datum.plusTage (fensterEnde geb k9.fenster) 10 := rfl

/-- **Satz (§ 4 Abs 7):** Der eEKP des Kindes ist noch offen, wenn die fünfte Kindesuntersuchung (letzte Pflichtuntersuchung,
    Ende ihres Fensters im 14. Lebensmonat) und sogar die neunte (Ende des 62. Lebensmonats) vorgenommen wird; er schließt
    erst zehn Tage danach. Geburt am 15. März 2027: Ende 14. Lebensmonat 14. Mai 2028, Ende 62. Lebensmonat 14. Mai 2032,
    Schließung am 24. Mai 2032 (Grenze beidseitig: am 23. Mai offen, am 24. Mai geschlossen). -/
theorem kind_ekp_offen_bis_zur_fuenften :
    fensterEnde ⟨2027, 3, 15⟩ k5.fenster = ⟨2028, 5, 14⟩ ∧
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2028, 5, 14⟩ = true ∧
    fensterEnde ⟨2027, 3, 15⟩ k9.fenster = ⟨2032, 5, 14⟩ ∧
    schliessungKind ⟨2027, 3, 15⟩ = ⟨2032, 5, 24⟩ ∧
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 23⟩ = true ∧
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = false := by
  decide +kernel

/-- **Satz (§ 4 Abs 8 Satz 1, Grenzen beidseitig):** Geburt am 10. Jänner 2028: Schließung am 2. April 2028 (83 Tage
    später; 2028 ist ein Schaltjahr); am 1. April 2028 ist der eEKP noch offen, am 2. April geschlossen. Ohne erfasste
    Geburt gilt dasselbe ab dem errechneten Geburtstermin. -/
theorem schwangere_ekp_grenzen :
    schliessungSchwangere (.geburt ⟨2028, 1, 10⟩) = ⟨2028, 4, 2⟩ ∧
    schwangereEkpOffen (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 1⟩ = true ∧
    schwangereEkpOffen (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 2⟩ = false ∧
    schliessungSchwangere (.errechneterTermin ⟨2028, 1, 10⟩) = ⟨2028, 4, 2⟩ ∧
    loeschungSchwangere (.geburt ⟨2028, 1, 10⟩) = ⟨2058, 1, 10⟩ := by
  decide +kernel

/-- Beispiel (Klemmregel, § 4 Abs 8 Satz 4): Geburt am 29. Februar 2028, Löschung der Daten der Schwangeren am
    28. Februar 2058 (kein 29. Februar im Jahr 2058; `Datum.plusJahre`). -/
theorem beispiel_loeschung_schalttag :
    loeschungSchwangere (.geburt ⟨2028, 2, 29⟩) = ⟨2058, 2, 28⟩ := by decide +kernel

/-- Beispiel (§ 4 Abs 7 Satz 2): Geburt am 15. März 2027, Löschung der Daten des Kindes am 14. Mai 2062 (30 Jahre
    nach dem 14. Mai 2032); die Schließung liegt davor. -/
theorem beispiel_loeschung_kind :
    loeschungKind ⟨2027, 3, 15⟩ = ⟨2062, 5, 14⟩ ∧
    Datum.lt (schliessungKind ⟨2027, 3, 15⟩) (loeschungKind ⟨2027, 3, 15⟩) = true := by decide +kernel

/-! ## Zugriff und Anonymisierung (§ 5 Abs 6 Z 4, § 7 Abs 4) -/

/-- § 5 Abs 6 Z 4 EKPG (Lesart): Darf ein Gesundheitsdiensteanbieter am Tag `zugriff` noch zugreifen, wenn die eindeutige
    Identität am Tag `pruefung` überprüft wurde? Vom Prüftag bis einschließlich zum 7. Tag danach. -/
def zugriffNochMoeglich (pruefung zugriff : Datum) : Bool :=
  Datum.le pruefung zugriff && Datum.le zugriff (Datum.plusTage pruefung 7)

/-- Grenzen beidseitig (§ 5 Abs 6 Z 4): Prüfung am 25. Februar 2028 (Schaltjahr): Zugriff am 3. März 2028 (7. Tag danach)
    möglich, am 4. März nicht mehr, vor der Prüfung nicht. -/
theorem zugriff_grenzen :
    zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 3, 3⟩ = true ∧ zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 3, 4⟩ = false ∧
    zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 2, 24⟩ = false ∧ zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 2, 25⟩ = true := by
  decide +kernel

/-- § 7 Abs 4 EKPG (Lesart): Der späteste Tag der Anonymisierung ist 50 Jahre nach der Speicherung (`Datum.plusJahre`);
    früher nur, sobald der Personenbezug nicht mehr erforderlich ist (nicht modelliert). -/
def anonymisierungSpaetestens (gespeichert : Datum) : Datum := Datum.plusJahre gespeichert 50

/-- Beispiel (§ 7 Abs 4): Gespeichert am 1. Oktober 2026 (Inkrafttreten): spätestens am 1. Oktober 2076 anonymisieren;
    gespeichert am 29. Februar 2028: am 28. Februar 2078 (Klemmregel). -/
theorem beispiel_anonymisierung :
    anonymisierungSpaetestens ⟨2026, 10, 1⟩ = ⟨2076, 10, 1⟩ ∧
    anonymisierungSpaetestens ⟨2028, 2, 29⟩ = ⟨2078, 2, 28⟩ := by decide +kernel

/-! ## Rechte des Kindes (§ 9 EKPG) -/

/-- Ergebnis der Prüfung der Entscheidungsfähigkeit des Kindes (§ 9 EKPG). `vermutet` heißt: nicht festgestellt, aber
    nach § 9 Abs 2 vermutet; `offen`: weder festgestellt noch vermutet. -/
inductive Faehigkeit where
  | ja
  | nein
  | vermutet
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2 EKPG: Entscheidungsfähigkeit eines Kindes mit der Geburt `geb` am `stichtag`. `fachlich` ist die
    Wertung nach § 24 Abs 2 ABGB (Eingabe, offen = nicht entschieden). Ist sie entschieden, geht sie vor; sonst greift die
    Vermutung ab dem vollendeten 14. Lebensjahr (Beginn des Geburtstages). -/
def entscheidungsfaehigkeit (geb stichtag : Datum) (fachlich : Wertung) : Faehigkeit :=
  match fachlich with
  | .ja => .ja
  | .nein => .nein
  | .offen => if Datum.vollendetAmAnfang geb stichtag 14 then .vermutet else .offen

/-- Darf das Kind seine Rechte nach § 8 Abs 3 selbst wahrnehmen (§ 9 Abs 1)? `vermutet` zählt als `ja`, `offen` bleibt
    offen. -/
def kindWahrnehmungSelbst : Faehigkeit → Wertung
  | .ja => .ja
  | .vermutet => .ja
  | .nein => .nein
  | .offen => .offen

/-- **Satz (§ 9 Abs 2, Grenzen beidseitig):** Kind, geboren am 10. Juni 2013: Am 10. Juni 2027 ist das 14. Lebensjahr
    vollendet (Vermutung), am 9. Juni 2027 nicht (offen). -/
theorem vermutung_grenze :
    entscheidungsfaehigkeit ⟨2013, 6, 10⟩ ⟨2027, 6, 10⟩ .offen = .vermutet ∧
    entscheidungsfaehigkeit ⟨2013, 6, 10⟩ ⟨2027, 6, 9⟩ .offen = .offen := by decide

/-- **Satz (§ 9 Abs 2 „im Zweifel“, Vorrang der Feststellung):** Eine entschiedene Wertung geht der Vermutung vor, in
    beiden Richtungen und für jedes Datum: Mit `.nein` bleibt ein 17-Jähriger nicht entscheidungsfähig, mit `.ja` ist ein
    Kind unter 14 entscheidungsfähig. -/
theorem feststellung_geht_vor (geb stichtag : Datum) :
    entscheidungsfaehigkeit geb stichtag .nein = .nein ∧ entscheidungsfaehigkeit geb stichtag .ja = .ja := by
  constructor <;> rfl

/-- **Satz (§ 9 Abs 2):** Die Vermutung entscheidet nie allein: bei offener Wertung ist das Ergebnis weder `ja` noch
    `nein` (sondern `vermutet` oder `offen`); ein festgestelltes `nein` verdrängt sie (`feststellung_geht_vor`). -/
theorem vermutung_nie_nein (geb stichtag : Datum) :
    entscheidungsfaehigkeit geb stichtag .offen ≠ .nein ∧ entscheidungsfaehigkeit geb stichtag .offen ≠ .ja := by
  unfold entscheidungsfaehigkeit
  by_cases h : Datum.vollendetAmAnfang geb stichtag 14 = true <;> simp [h]

/-- Die praktische Antwort `kindWahrnehmungSelbst` folgt der festgestellten Wertung: `nein` bleibt `nein`, `ja` bleibt `ja`,
    gleich welches Alter das Kind hat (§ 9 Abs 1). -/
theorem wahrnehmung_beispiele (geb stichtag : Datum) :
    kindWahrnehmungSelbst (entscheidungsfaehigkeit geb stichtag .nein) = .nein ∧
    kindWahrnehmungSelbst (entscheidungsfaehigkeit geb stichtag .ja) = .ja := by
  constructor <;> rfl

/-! ## Träger und Kosten (§ 3 Abs 1, 5, 7, 7a, 8) -/

/-- Die drei Personengruppen des § 3 Abs 1 EKPG. -/
inductive Gruppe where
  /-- Z 1: in der gesetzlichen Krankenversicherung pflichtversichert oder freiwillig versichert. -/
  | versichert
  /-- Z 2: als Angehörige Anspruch auf Leistungen der gesetzlichen Krankenversicherung. -/
  | angehoerig
  /-- Z 3: alle übrigen Personen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Wer führt die ärztlichen Untersuchungen durch, also welcher Träger ist zuständig (§ 3 Abs 1 EKPG)? -/
inductive Traeger where
  /-- Z 1: der Träger der Krankenversicherung der Person. -/
  | eigenerTraeger
  /-- Z 2: der Versicherungsträger, gegen den sich der Anspruch des Angehörigen richtet. -/
  | anspruchsTraeger
  /-- Z 3: die Österreichische Gesundheitskasse. -/
  | oegk
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 bis 3 EKPG. -/
def traeger : Gruppe → Traeger
  | .versichert => .eigenerTraeger
  | .angehoerig => .anspruchsTraeger
  | .uebrige => .oegk

/-- Kostenarten, für die § 3 den Anteil des Ausgleichsfonds für Familienbeihilfen regelt. -/
inductive Leistung where
  /-- Ärztliche Untersuchungen nach § 2 EKPG (Abs 5). -/
  | aerztlicheUntersuchung
  /-- Gesundheitsgespräch bei einem Gesundheitsdiensteanbieter nach § 2 Abs 3 Z 1, also einer Ärztin oder einem Arzt
      (Abs 5, Abs 7a). -/
  | gesundheitsgespraechAerztlich
  /-- Gesundheitsgespräch bei einer Hebamme (§ 2 Abs 3 Z 3; Abs 7). -/
  | gesundheitsgespraechHebamme
  /-- Beratungen mit einer Hebamme (Abs 7). -/
  | hebammenberatung
  /-- Betrieb und Wartung des eEKP (Abs 8). -/
  | betriebEekp
  deriving DecidableEq, Repr

/-- Anteil des Ausgleichsfonds für Familienbeihilfen in Dritteln (3 = zur Gänze, 2 = zu zwei Dritteln): § 3 Abs 5
    (Gruppe `uebrige`: ärztliche Untersuchungen und ärztliches Gesundheitsgespräch zur Gänze, sonst zwei Drittel),
    Abs 7 (Hebammenleistungen: zwei Drittel für alle), Abs 8 (Betrieb: zwei Drittel). -/
def fondsDrittel : Gruppe → Leistung → Nat
  | .uebrige, .aerztlicheUntersuchung => 3
  | .uebrige, .gesundheitsgespraechAerztlich => 3
  | _, _ => 2

/-- Anteil des Ausgleichsfonds in Cent bei Gesamtkosten `kosten` (Lesart: Abrundung, siehe Kopf). -/
def fondsCent (g : Gruppe) (l : Leistung) (kosten : Nat) : Nat := kosten * fondsDrittel g l / 3

/-- Anteil der Träger der Krankenversicherung in Cent (Rest). -/
def kvCent (g : Gruppe) (l : Leistung) (kosten : Nat) : Nat := kosten - fondsCent g l kosten

/-- **Satz (§ 3 Abs 5 bis 8):** Fonds und Träger decken immer genau die Gesamtkosten, und der Fonds trägt nie mehr als
    die Gesamtkosten (die Teilung verliert und erfindet keinen Cent). -/
theorem kostenteilung_summe (g : Gruppe) (l : Leistung) (kosten : Nat) :
    fondsCent g l kosten + kvCent g l kosten = kosten ∧ fondsCent g l kosten ≤ kosten := by
  have h : fondsDrittel g l ≤ 3 := by
    cases g <;> cases l <;> simp [fondsDrittel]
  have : kosten * fondsDrittel g l / 3 ≤ kosten := by
    have : kosten * fondsDrittel g l ≤ kosten * 3 := Nat.mul_le_mul_left _ h
    omega
  unfold kvCent fondsCent
  omega

/-- **Satz (§ 3 Abs 5, Abs 7):** Der Ausgleichsfonds trägt die Kosten zur Gänze nur bei Personen der Gruppe Z 3 und nur
    bei ärztlichen Untersuchungen und beim ärztlichen Gesundheitsgespräch; bei jeder anderen Gruppe oder Leistung trägt er
    zwei Drittel (mit dem Rest der Träger, `kostenteilung_summe`). -/
theorem fonds_vollstaendig_nur_aerztlich_gruppe3 (g : Gruppe) (l : Leistung) :
    (fondsDrittel g l = 3 ↔ (g = .uebrige ∧ (l = .aerztlicheUntersuchung ∨ l = .gesundheitsgespraechAerztlich))) ∧
    (fondsDrittel g l ≠ 3 → fondsDrittel g l = 2) := by
  cases g <;> cases l <;> simp [fondsDrittel]

/-- **Satz (§ 3 Abs 7a):** Dasselbe Gesundheitsgespräch kostet den Fonds für eine Person der Gruppe Z 3 unterschiedlich viel,
    je nachdem, ob es bei einer Ärztin oder bei einer Hebamme stattfindet: bei Gesamtkosten von 90 Euro (9000 Cent) trägt
    der Fonds 9000 Cent beim ärztlichen und 6000 Cent beim Gesundheitsgespräch durch eine Hebamme. -/
theorem gespraech_wahlweise_kosten :
    fondsCent .uebrige .gesundheitsgespraechAerztlich 9000 = 9000 ∧
    fondsCent .uebrige .gesundheitsgespraechHebamme 9000 = 6000 ∧
    kvCent .uebrige .gesundheitsgespraechAerztlich 9000 = 0 ∧
    kvCent .uebrige .gesundheitsgespraechHebamme 9000 = 3000 := by decide

/-- Rechenbeispiel mit Rest (Lesart: Abrundung beim Fonds): 100 Cent ärztliche Untersuchung bei einer Versicherten: Fonds
    66 Cent, Träger 34 Cent; bei der Gruppe Z 3: Fonds 100 Cent. -/
theorem beispiel_kosten_rest :
    fondsCent .versichert .aerztlicheUntersuchung 100 = 66 ∧ kvCent .versichert .aerztlicheUntersuchung 100 = 34 ∧
    fondsCent .uebrige .aerztlicheUntersuchung 100 = 100 ∧ kvCent .angehoerig .betriebEekp 3 = 1 := by decide

/-- Beispiel (§ 3 Abs 1): jede der drei Gruppen hat ihren Träger. -/
theorem beispiel_traeger :
    traeger .versichert = .eigenerTraeger ∧ traeger .angehoerig = .anspruchsTraeger ∧ traeger .uebrige = .oegk := by decide

/-! ## Inkrafttreten und ausschließlich elektronische Dokumentation (§ 12, § 13) -/

/-- Die Gruppen von Bestimmungen des § 12 EKPG mit eigenem Inkrafttreten. -/
inductive Gruppe12 where
  /-- § 6 Abs 1 (Z 1). -/
  | paragraph6Abs1
  /-- § 4 Abs 1, § 8 Abs 1 und § 11 (Z 2). -/
  | paragraph4Abs1_8Abs1_11
  /-- § 4 Abs 4a (Z 3). -/
  | paragraph4Abs4a
  /-- Alle übrigen Bestimmungen (Z 4). -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 12 EKPG: Tag des Inkrafttretens der Gruppe. -/
def inKraftSeit : Gruppe12 → Datum
  | .paragraph6Abs1 => ⟨2028, 1, 1⟩
  | .paragraph4Abs1_8Abs1_11 => ⟨2023, 6, 30⟩
  | .paragraph4Abs4a => ⟨2029, 3, 1⟩
  | .uebrige => ⟨2026, 10, 1⟩

/-- Ist die Gruppe am Tag `tag` in Kraft? -/
def inKraft (g : Gruppe12) (tag : Datum) : Bool := Datum.le (inKraftSeit g) tag

/-- Grenzen beidseitig (§ 12 EKPG): Die übrigen Bestimmungen (etwa § 4 Abs 7 und 8) gelten ab 1. Oktober 2026, nicht am
    30. September; § 6 Abs 1 ab 1. Jänner 2028, § 4 Abs 4a ab 1. März 2029, § 4 Abs 1, § 8 Abs 1 und § 11 ab 30. Juni 2023. -/
theorem inkrafttreten_grenzen :
    inKraft .uebrige ⟨2026, 10, 1⟩ = true ∧ inKraft .uebrige ⟨2026, 9, 30⟩ = false ∧
    inKraft .paragraph6Abs1 ⟨2028, 1, 1⟩ = true ∧ inKraft .paragraph6Abs1 ⟨2027, 12, 31⟩ = false ∧
    inKraft .paragraph4Abs4a ⟨2029, 3, 1⟩ = true ∧ inKraft .paragraph4Abs4a ⟨2029, 2, 28⟩ = false ∧
    inKraft .paragraph4Abs1_8Abs1_11 ⟨2023, 6, 30⟩ = true ∧ inKraft .paragraph4Abs1_8Abs1_11 ⟨2023, 6, 29⟩ = false := by decide

/-- § 13 Abs 1 Satz 1 EKPG: Wird eine Schwangerschaft, die am `feststellung` ärztlich festgestellt wurde, ausschließlich
    im eEKP dokumentiert (Verpflichtungstermin 1. Oktober 2027; Pilotphasen nach Satz 2 nicht modelliert)? -/
def schwangerschaftNurEekp (feststellung : Datum) : Bool := Datum.le ⟨2027, 10, 1⟩ feststellung

/-- § 13 Abs 1 Satz 1 EKPG: Wird ein Kind ausschließlich im eEKP dokumentiert? Entweder, weil es aus einer ab 1. Oktober
    2027 festgestellten Schwangerschaft hervorgeht (`feststellungMutter`), oder weil es ab 1. März 2028 geboren wurde. -/
def kindNurEekp (geburt : Datum) (feststellungMutter : Option Datum) : Bool :=
  (match feststellungMutter with
    | some f => schwangerschaftNurEekp f
    | none => false) || Datum.le ⟨2028, 3, 1⟩ geburt

/-- **Satz (§ 13 Abs 1, Grenzen beidseitig):** Feststellung am 30. September 2027: noch nicht; am 1. Oktober 2027: ja.
    Kind ohne Bezug zur Feststellung: geboren am 29. Februar 2028 noch nicht, am 1. März 2028 ja. -/
theorem eekp_grenzen :
    schwangerschaftNurEekp ⟨2027, 9, 30⟩ = false ∧ schwangerschaftNurEekp ⟨2027, 10, 1⟩ = true ∧
    kindNurEekp ⟨2028, 2, 29⟩ none = false ∧ kindNurEekp ⟨2028, 3, 1⟩ none = true := by decide

/-- **Satz (§ 13 Abs 1, zwei voneinander unabhängige Wege):** Ein Kind kann ausschließlich im eEKP dokumentiert werden,
    obwohl es vor dem 1. März 2028 geboren ist (Mutter: Feststellung am 1. Oktober 2027, Geburt am 15. Dezember 2027),
    und ein Kind aus einer früher festgestellten Schwangerschaft, wenn es ab dem 1. März 2028 geboren wird (Mutter:
    Feststellung am 30. September 2027, Geburt am 1. März 2028). Dagegen nicht: Feststellung 30. September 2027 und
    Geburt am 29. Februar 2028. -/
theorem kind_nur_eekp_zwei_wege :
    kindNurEekp ⟨2027, 12, 15⟩ (some ⟨2027, 10, 1⟩) = true ∧
    kindNurEekp ⟨2028, 3, 1⟩ (some ⟨2027, 9, 30⟩) = true ∧
    kindNurEekp ⟨2028, 2, 29⟩ (some ⟨2027, 9, 30⟩) = false := by decide

end AustrianLawLean.EKPG.Datenhaltung
