import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Parteienförderungsgesetz: Jahresbetrag aus Sockel und Steigerung, Antragsfrist (§§ 3, 4)

Fassung: RIS, Landesrecht Salzburg, Salzburger Parteienförderungsgesetz (Gesetzesnummer `10000389`), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl Nr 79/1981, letzte Änderung LGBl Nr 133/2025. Dokumentnummern: § 3 (`LSB40000341`), § 4 (`LSB40030175`,
in Kraft bis 31. Dezember 2026; ab 1. Jänner 2027 `LSB40030177`, Abs 1 bis 3 wortgleich), § 5 (`LSB40027340`), § 6 (`LSB40017480`),
§ 16 (`LSB40032182`, seit 23. Dezember 2026,
abgerufen am 25. Dezember 2026).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 3 Abs 2:** „Die Parteienförderung ist bis längstens 1. September des Jahres zu beantragen, das dem Jahr, für das die Förderung
  begehrt wird, vorangeht.“
* **§ 3 Abs 2 Satz 2:** „Der Antrag einer auf Grund einer Landtagswahl neu im Landtag vertretenen Partei gilt auch als rechtzeitig
  gestellt, wenn er binnen drei Monaten ab dem Wahltag bei der Landesregierung einlangt.“
* **§ 4 Abs 1:** „Der Jahresbetrag der Parteienförderung umfaßt den Sockelbetrag und den Steigerungsbetrag.“
* **§ 4 Abs 2:** „Der Sockelbetrag ist unabhängig von der im Salzburger Landtag gegebenen Mandatszahl; er beträgt für die
  Landtagspartei 112.950 €.“
* **§ 4 Abs 3:** „Der Steigerungsbetrag ist so zu berechnen, dass der Landtagspartei je ihr zugehörigem Mitglied des Salzburger
  Landtages, das in einem ihrer Wahlvorschläge für die letzte Landtagswahl enthalten war, ein Betrag in der Höhe des 1,11-Fachen des
  Sockelbetrages zusteht.“
* **§ 4 Abs 4 Satz 1 (Fassung `LSB40030177`, ab 1. Jänner 2027):** „Der Sockelbetrag ist mit dem von der Bundesanstalt Statistik Austria
  verlautbarten Verbraucherpreisindex 2005 oder mit dem an dessen Stelle tretenden amtlichen Index jeweils für den Monat Mai des
  vorhergegangenen und des zweitvorhergegangenen Jahres wertgesichert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert sind: der Jahresbetrag der Landtagspartei aus Sockel und Steigerung (§ 4 Abs 1 bis 3), mit dem maßgeblichen Sockelbetrag
als Eingabe, die Antragsfrist 1. September des Vorjahres (§ 3 Abs 2 Satz 1) und die Dreimonatsfrist
für neu vertretene Parteien (Satz 2).

**Lesarten und Annahmen:**
* Die Antragstage sind **Tage des Einlangens** bei der Landesregierung, als gültige Kalendertage vorausgesetzt (ebenso der Wahltag).
  Ein Postlauf (etwa nach § 33 Abs 3 AVG) ist nicht berücksichtigt; ob er hier gilt, sagt das Gesetz nicht, das bleibt offen.
  Geprüft wird nur das Fristende; ein früher eingebrachter Antrag gilt nicht als verspätet.
* Für welche Förderjahre Satz 2 gilt, sagt der Text nicht; der Aufrufer nennt den Wahltag nur, wenn er den Satz anwendet.
* § 4 Abs 2 nennt 112 950 Euro, § 4 Abs 4 sichert den Betrag wert. Abs 4 war nach § 16 Abs 7 ab 2019 bis zum Ende der
  16. Gesetzgebungsperiode und ist nach § 16 Abs 10 und 11 für 2026 bis 2028 nicht anzuwenden. Ob Anpassungen aus
  den übrigen Jahren in einem solchen Jahr fortwirken, sagt der Text nicht ausdrücklich; das Modell lässt es offen und rechnet keine
  Anpassung nach. Der für das Förderjahr maßgebliche Sockelbetrag ist deshalb eine Eingabe; `grundsockelCent` ist
  nur der Betrag des Gesetzestexts.
* Der Jahresbetrag wird in Hundertstel Cent geführt, damit auch bei einem wertgesicherten Sockel nichts gerundet wird.
* Die Zahl der der Partei zugehörigen Mitglieder des Landtags, die in einem ihrer Wahlvorschläge enthalten waren, ist eine Eingabe (§ 4 Abs 3), ebenso die Vertretung im Landtag.
* Für eine nicht im Landtag vertretene Partei nennt § 4 keinen Betrag; das Modell sagt dann „nicht geregelt“ (`none`), nicht null.
* Angenommen ist, dass kein Fall des § 4 Abs 2a vorliegt (ein Mitglied mehrerer Parteien) und dass das Förderjahr kein Wahljahr ist (Abs 5).
* Ob ein 1. September oder das Ende der Dreimonatsfrist, die auf einen freien Tag fallen, auf den nächsten Werktag rücken (§ 33 Abs 2 AVG),
  sagt das Gesetz nicht; zwischen
  beiden Enden ist das Ergebnis offen.

## Rechtsprechung

Abfrage vom 22. Dezember 2026 (RIS, Volltextsuche ‚ParteienförderungsG‘, der Kurztitel im RIS; VfGH, VwGH, LVwG). Beide Entscheidungen
betreffen § 4 Abs 3 in früheren Fassungen; gelesen sind die Rechtssätze. Die geltende Fassung (LGBl Nr 26/2018) gilt seit Beginn der
16. Gesetzgebungsperiode (§ 16 Abs 6).

* **VfGH 13. 10. 2016, E 1406/2016** (ECLI:AT:VFGH:2016:E1406.2016), zur Fassung LGBl Nr 68/2015: Der Steigerungsbetrag hing damals an den bei
  der letzten Landtagswahl erzielten Mandaten; Austritte von Abgeordneten aus der Partei änderten ihn nicht. Der geltende Abs 3 zählt
  dagegen die der Partei zugehörigen Mitglieder, die in einem ihrer Wahlvorschläge enthalten waren.
* **VfGH 14. 6. 2017, G 62/2017 ua** (ECLI:AT:VFGH:2017:G62.2017), hob § 4 Abs 3 in der Fassung LGBl Nr 7/2017 (und die Wortfolge „und 3“ in § 16 Abs 5) wegen Verstoßes gegen
  den Gleichheitssatz auf: die Berechnung wurde während der laufenden Gesetzgebungsperiode mit Wirkung für sie geändert (nach dem Leitsatz
  rückwirkend). Dass die Höhe sowohl an der Teilnahme an der Wahl als auch an der tatsächlichen Zahl der
  zugehörigen Mitglieder hängt, ist nach diesem Rechtssatz grundsätzlich unbedenklich und für künftige Gesetzgebungsperioden möglich.

Das Modell folgt dem geltenden Wortlaut; ein eigener Rechtsprechungssatz ist nicht formalisiert.

## Befunde

* **Der Sockelbetrag ist wertgesichert:** § 4 Abs 2 nennt 112 950 Euro, Abs 4 passt den Betrag an den Verbraucherpreisindex an (§ 16 Abs 7
  sowie Abs 10 und 11 setzen das für einzelne Jahre aus). Der Betrag eines Jahres lässt sich deshalb nicht einfach aus Abs 2 ablesen.
* **Jedes weitere Mitglied bringt das 1,11-Fache des Sockels (`jahresbetrag_je_mitglied`):** Mit dem Betrag des Gesetzestexts sind das
  125 374,50 Euro, für zwei Mitglieder zusammen mit dem Sockel 363 699 Euro (Rechenbeispiel).
* **Die Antragsfrist liegt vor dem Jahr, für das gefördert wird (`sbgAntragsfrist_grenze`):** Für das Förderjahr 2027 ist der Antrag am
  1. September 2026 rechtzeitig, am 2. September 2026 nicht mehr. Fällt der 1. September auf einen freien
  Tag, ist bis zum nächsten Werktag offen. Eine neu vertretene Partei kann auch noch binnen drei Monaten ab dem Wahltag rechtzeitig sein
  (`sbgAntragsfrist_neu`).

## Nicht modelliert

* § 1 (Landtagsparteien), § 2 (Antragsteller, zustellungsbevollmächtigter Vertreter), § 3 Abs 1 und 4.
* § 5 Abs 1 (Bescheid), § 6 Abs 2 bis 4 (Inserateverbot, Prüfung), § 7 Abs 1 (Übereinkommen), § 8, § 13 Abs 1 und 3 (Antragsteller,
  Fälligkeit des Beitrags), § 15.
* § 3 Abs 3, § 4 Abs 2a, 4 und 5, § 5 Abs 2, §§ 6, 7, 12, 13 Abs 2 und 14 stehen in `SbgPFG/Verwendung.lean`, §§ 9 bis 11 in
  `SbgPFG/Fraktionen.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4 Salzburger Parteienförderungsgesetz: Sockel, Steigerung je Mitglied, Antragsfristen | `jahresbetrag_je_mitglied`, `sbgAntragsfrist_wochenende`

namespace AustrianLawLean.SbgPFG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 4 Abs 2: der im Gesetz genannte Sockelbetrag in Cent (112 950 Euro), ohne Wertsicherung nach Abs 4. -/
def grundsockelCent : Nat := 11295000

/-- Eine Partei für die Förderung. Beide Felder sind Tatsachen ohne Voreinstellung. -/
structure Landtagspartei where
  /-- § 4 Abs 2: die Partei ist im Salzburger Landtag vertreten. -/
  landtagsvertreten : Bool
  /-- § 4 Abs 3: der Partei zugehörige Mitglieder des Landtages, die in einem ihrer Wahlvorschläge für die letzte Landtagswahl enthalten waren. -/
  mitglieder : Nat

/-- § 4 Abs 1 bis 3: Jahresbetrag in Hundertstel Cent: Sockel plus je Mitglied das 1,11-Fache des Sockels. `sockelCent` ist der für das
Förderjahr maßgebliche Sockelbetrag (Abs 2 mit Abs 4). `none`: nicht im Landtag vertreten, § 4 nennt dafür keinen Betrag.
Angenommen ist, dass kein Fall des Abs 2a oder Abs 5 vorliegt. -/
def jahresbetragHundertstelCent (sockelCent : Nat) (p : Landtagspartei) : Option Nat :=
  if p.landtagsvertreten then some (100 * sockelCent + p.mitglieder * (111 * sockelCent)) else none

/-- § 3 Abs 2: welche Fristen für den Antrag gelten. -/
inductive Antragsart where
  /-- Antrag einer Partei, die nicht auf Grund einer Landtagswahl neu im Landtag vertreten ist. -/
  | bisherig
  /-- Partei, die auf Grund einer Landtagswahl neu im Landtag vertreten ist (Satz 2); Wahltag. -/
  | neuVertreten (wahltag : Datum)

/-- § 3 Abs 2: ist der Antrag mit dem Tag des Einlangens `einlangen` rechtzeitig? Satz 1: bis 1. September des Jahres vor dem Förderjahr.
Satz 2: für eine neu vertretene Partei „auch“ binnen drei Monaten ab dem Wahltag. Ob ein freier Tag ein Fristende verschiebt, ist offen;
ein Postlauf ist nicht berücksichtigt. -/
def rechtzeitig (foerderJahr : Nat) (einlangen : Datum) : Antragsart → Wertung
  | .bisherig => rechtzeitigMitOderOhneVerschiebung { jahr := foerderJahr - 1, monat := 9, tag := 1 } einlangen
  | .neuVertreten w =>
    Wertung.oder (rechtzeitigMitOderOhneVerschiebung { jahr := foerderJahr - 1, monat := 9, tag := 1 } einlangen)
      (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate w 3) einlangen)

/-! ## Sätze -/

/-- § 4 Abs 1 bis 3 mit dem Betrag des Gesetzestexts: zwei Mitglieder ergeben 363 699 Euro (in Hundertstel Cent). -/
theorem jahresbetrag_grundsockel :
    jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := true, mitglieder := 2 } = some (100 * 36369900) := by
  decide

/-- § 4 Abs 3: jedes weitere Mitglied erhöht den Jahresbetrag einer vertretenen Partei um das 1,11-Fache des Sockels (in Hundertstel Cent). -/
theorem jahresbetrag_je_mitglied (s m : Nat) :
    jahresbetragHundertstelCent s { landtagsvertreten := true, mitglieder := m + 1 } =
      (jahresbetragHundertstelCent s { landtagsvertreten := true, mitglieder := m }).map (· + 111 * s) := by
  simp [jahresbetragHundertstelCent, Nat.succ_mul, Nat.add_assoc]

example : jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := true, mitglieder := 2 } =
    (jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := true, mitglieder := 1 }).map (· + 111 * grundsockelCent) :=
  jahresbetrag_je_mitglied _ 1

/-- § 4 (ausgewiesen, entfaltet die Definition): ohne Vertretung im Landtag ist kein Betrag geregelt. -/
theorem jahresbetrag_nicht_vertreten (s m : Nat) :
    jahresbetragHundertstelCent s { landtagsvertreten := false, mitglieder := m } = none := rfl

example : jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := false, mitglieder := 5 } = none := by decide

/-- § 4 Abs 1 bis 3: ein höherer Sockel oder mehr Mitglieder senken den Jahresbetrag einer vertretenen Partei nie. -/
theorem sbgJahresbetrag_nie_sinkend (s t a b : Nat) (hs : s ≤ t) (hm : a ≤ b) :
    ∃ x y, jahresbetragHundertstelCent s { landtagsvertreten := true, mitglieder := a } = some x ∧
      jahresbetragHundertstelCent t { landtagsvertreten := true, mitglieder := b } = some y ∧ x ≤ y := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  exact Nat.add_le_add (Nat.mul_le_mul_left _ hs) (Nat.mul_le_mul hm (Nat.mul_le_mul_left _ hs))

example : ∃ x y, jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := true, mitglieder := 1 } = some x ∧
    jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := true, mitglieder := 2 } = some y ∧ x ≤ y :=
  sbgJahresbetrag_nie_sinkend _ _ 1 2 (Nat.le_refl _) (by decide)

/-- § 3 Abs 2: für das Förderjahr 2027 ist ein Antrag am 1. September 2026 rechtzeitig, am 2. September 2026 nicht mehr. -/
theorem sbgAntragsfrist_grenze :
    rechtzeitig 2027 ⟨2026, 9, 1⟩ .bisherig = .ja ∧ rechtzeitig 2027 ⟨2026, 9, 2⟩ .bisherig = .nein := by
  decide +kernel

/-- Der 1. September 2029 ist ein Samstag: am Montag, 3. September 2029, ist offen, ob der Antrag noch rechtzeitig ist. -/
theorem sbgAntragsfrist_wochenende : rechtzeitig 2030 ⟨2029, 9, 3⟩ .bisherig = .offen := by
  decide +kernel

/-- § 3 Abs 2 Satz 2: Wahl am 23. April 2028, Förderjahr 2028. Die drei Monate enden am Sonntag, 23. Juli 2028: am 21. Juli rechtzeitig,
am 24. Juli offen (Verschiebung), am 25. Juli verspätet. -/
theorem sbgAntragsfrist_neu :
    rechtzeitig 2028 ⟨2028, 7, 21⟩ (.neuVertreten ⟨2028, 4, 23⟩) = .ja ∧
    rechtzeitig 2028 ⟨2028, 7, 24⟩ (.neuVertreten ⟨2028, 4, 23⟩) = .offen ∧
    rechtzeitig 2028 ⟨2028, 7, 25⟩ (.neuVertreten ⟨2028, 4, 23⟩) = .nein := by
  decide +kernel

/-- § 3 Abs 2 Satz 2 („auch“): die Frist des Satzes 1 (1. September 2029, ein Samstag) gilt für eine neu vertretene Partei weiter. -/
theorem sbgAntragsfrist_neu_satz1 :
    rechtzeitig 2030 ⟨2029, 9, 1⟩ (.neuVertreten ⟨2028, 4, 23⟩) = .ja ∧
    rechtzeitig 2030 ⟨2029, 9, 2⟩ (.neuVertreten ⟨2028, 4, 23⟩) = .offen ∧
    rechtzeitig 2030 ⟨2029, 9, 4⟩ (.neuVertreten ⟨2028, 4, 23⟩) = .nein := by
  decide +kernel

end AustrianLawLean.SbgPFG.Foerderung
