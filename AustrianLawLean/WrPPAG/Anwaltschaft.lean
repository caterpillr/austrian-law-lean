import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Pflege-, Patientinnen- und Patientenanwaltschaft: Zuständigkeit, Verzicht, Berichtsfrist, Übergang (Art. 1 § 1, § 2 Z 1, § 4 Abs 2, § 6, § 8, § 9 Abs 4)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20000307 (Wien). Wortlaut: RIS, Fassung in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026). Die Paragraphen des Gesetzes
heißen im RIS „Art. 1 §“, hier ebenso.

Fassung: Gesetzesnummer `20000307`: Art 1 § 1 (`LWI40005585`), Art 1 § 2 (`LWI40005586`), Art 1 § 4 (`LWI40005588`), Art 1 § 6 (`LWI40005590`),
Art 1 § 8 (`LWI40005592`), Art 1 § 9 (`LWI40005593`).

**Fassungen.** Art. 1 §§ 1 bis 4, 6, 8 und 9 gelten in der Fassung vom 19. August 2011. Art. 1 § 5
hat eine Fassung seit 1. September 2025 und ist nicht modelliert. Die Funktionen mit Datum antworten vor dem 19. August 2011
`offen`.

**Zählweise.** Eine Verzichtserklärung wird nach § 4 Abs 2 „mit dem Ablauf des Tages des Einlangens der Verzichtserklärung wirksam“. Die Person ist also am Tag des
Einlangens noch im Amt und nicht mehr am folgenden Tag. Die Berichtsfrist (§ 6) ist der 30. September, Einlangen beim Amt der
Landesregierung als Lesart: der Text sagt nicht, ob es auf den Eingang oder die Absendung ankommt.

## Rechtsprechung

Suche nach dem Titel ‚Wiener Pflege-, Patientinnen- und Patientenanwaltschaft‘ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Stand 31. Dezember 2026).

## Geltungsbeginn

Die Funktionen mit Stichtag antworten vor dem 19. August 2011 `offen`. Für die Berichtsfrist zählt der Stichtag der Frist (30. September des
Jahres), nicht der Tag des Berichts.

## Befunde

* **Ein Verzicht wirkt erst am Ende des Tages des Einlangens** (`verzichtImAmt`): Am Tag des Einlangens bleibt die Person im Amt, am
  Folgetag ist sie es nicht mehr. Angenommen ist eine wirksam, also schriftlich, eingelangte Erklärung (§ 4 Abs 2 Satz 2). `ja` sagt
  nur, dass der Verzicht noch nicht wirkt; ob die Bestellung durch Zeitablauf oder Tod beendet ist, prüft die Funktion nicht.
* **Die Berichtsfrist fällt auf ein Wochenende** (`berichtRechtzeitig`): Ist der 30. September ein Werktag, gilt er ohne Verschiebung. Fällt
  er auf Samstag oder Sonntag, ist die Antwort für die Tage bis zum folgenden Montag `offen`, weil der Text keine Verschiebung anordnet
  (Rahmen der Verschiebung nicht festgelegt).
* **Bis zur Bestellung nach § 4 besorgt die alte Patientenanwaltschaft die Aufgaben** (`aufgabenBesorgtVon`, § 9 Abs 4): Der Text sagt
  „gilt solange als“ die neue Anwaltschaft, bis eine Bestellung erfolgt. Die Bestellung ist eine Tatsache, eine Eingabe.
* **Landesverwaltungsabgaben fallen nicht an** (`verwaltungsabgabeFaellig`, § 8); ob eine Beratung selbst etwas kostet, sagt das Gesetz nicht.
* **Außerhalb Wiens oder außerhalb der Gesundheits- und Pflegeangelegenheiten ist die Anwaltschaft nicht zuständig** (`zustaendig`):
  Beide Tatsachen müssen feststehen; fehlt eine, bleibt die Antwort `offen`, wenn sie unklar ist, und ist `nein`, wenn sie verneint ist.

## Nicht modelliert

* Art. 1 § 2 Z 2 bis 6: Aufgaben (Aufklärung, Auskunft, Empfehlungen, sonstige Aufgaben), Zusammenarbeit mit den
  Berufsvertretungen (Organisation, Befugnis ohne Rechenregel). § 2 hat keine Absätze; die Zuständigkeit folgt aus § 2 Z 1.
* Art. 1 § 3 Abs 1 und 2: Auskunfts- und Unterstützungspflichten gegenüber der Anwaltschaft samt der Unwirksamkeit von
  Verschwiegenheitspflichten (§ 3 Abs 1 Satz 3); keine Frist.
* Art. 1 § 4 Abs 1 und 3: Bestellung für fünf Jahre nach öffentlicher Ausschreibung und Widerruf bei fehlender Eignung. Die fünf Jahre sind keine
  gerechnete Frist (Beginn nicht im Text), der Widerruf ist eine Wertung.
* Art. 1 § 5 (Weisungsfreiheit, Geheimhaltung, Auskunft an die Landesregierung): Fassung seit 2025, nicht gerechnet.
* Art. 1 § 7: Personal und Sachmittel durch das Amt der Landesregierung.
* Art. 1 § 9 Abs 1 bis 3: Inkrafttreten und Außerkrafttreten des Gesetzes vom Jahr 1992, Verfassungsbestimmung in § 9 Abs 2 (Daten der
  Kundmachung, nicht gerechnet).

-/

-- Modultabelle: Art. 1 §§ 1, 2 Z 1, 4 Abs 2, 6, 8, 9 Abs 4 Wiener Pflege-, Patientinnen- und Patientenanwaltschaft (Zuständigkeit, Verzicht, Berichtsfrist 30. September, Abgaben, Übergang) | `beispiel_bericht_wochenende`, `beispiel_wr_verzicht`

namespace AustrianLawLean.WrPPAG.Anwaltschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Stichtag der Fassung vom 19. August 2011 (Art. 1 §§ 1 bis 4, 6 und 9). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2011, 8, 19⟩

/-- Zuständigkeit nach Art. 1 § 1 und § 2 Z 1: Beschwerden in allen Angelegenheiten des Gesundheitswesens und Pflegebereichs in
Wien. Die Tatsachen `angelegenheit` (Gesundheits- oder Pflegeangelegenheit) und `inWien` sind Eingaben. Beide `ja`: `ja`; eine Verneinung
einer der beiden: `nein`. Vor dem Stichtag `offen`. Stelle: Art. 1 § 1 und § 2 Z 1.
    @key 20000307/art1p1@LWI40005585/t1
    @key 20000307/art1p2@LWI40005586/z1 -/
def zustaendig (d : Datum) (angelegenheit inWien : Wertung) : Wertung :=
  if Datum.lt d fassungStichtag then .offen
  else Wertung.und angelegenheit inWien

/-- Wirksamkeit des Verzichts nach Art. 1 § 4 Abs 2: „mit dem Ablauf des Tages des Einlangens der Verzichtserklärung wirksam“. Angenommen ist eine schriftliche Erklärung (§ 4 Abs 2 Satz 2). Am Tag
`einlangen` und davor ist die Person `ja` noch im Amt; ab dem Folgetag `nein`. Vor dem Stichtag `offen`. Stelle: Art. 1 § 4 Abs 2.
    @key 20000307/art1p4@LWI40005588/abs2/satz2 -/
def verzichtImAmt (einlangen d : Datum) : Wertung :=
  if Datum.lt d fassungStichtag then .offen
  else if Datum.le d einlangen then .ja else .nein

/-- Die Berichtsfrist des Art. 1 § 6: „spätestens bis 30. September jeden Jahres“. Der Bericht über das Vorjahr ist fällig am 30. September
des Jahres `jahr`. Der Eingang `eingang` ist rechtzeitig (`ja`), wenn er nicht nach dem Frist-Tag liegt. Fällt der Frist-Tag auf einen
Samstag (5) oder Sonntag (6), gilt der folgende Montag als `offen` (Verschiebung nicht geregelt), danach `nein`. Vor dem Stichtag `offen`.
Stelle: Art. 1 § 6; Wochentag nach `Datum.wochentag` (0 Montag). Zählt mit Tagen, nicht mit `toTag`.
    @key 20000307/art1p6@LWI40005590/t1/satz1 -/
def berichtRechtzeitig (eingang : Datum) (jahr : Nat) : Wertung :=
  let frist : Datum := ⟨jahr, 9, 30⟩
  let rest : Nat := if frist.wochentag = 5 then 2 else if frist.wochentag = 6 then 1 else 0
  if Datum.lt frist fassungStichtag then .offen
  else if Datum.le eingang frist then .ja
  else if Datum.le eingang (Datum.plusTage frist rest) then .offen
  else .nein

/-- Wer die Aufgaben der Anwaltschaft besorgt. -/
inductive Traeger where
  /-- Die bisherige Wiener Patientenanwaltschaft. -/
  | bisherige
  /-- Die nach § 4 bestellte Leitung. -/
  | neue
  /-- Nicht entschieden (Bestellung unklar oder vor dem Stichtag). -/
  | offen
  deriving DecidableEq, Repr

/-- Art. 1 § 9 Abs 4: Die bisherige Patientenanwaltschaft gilt als neue Anwaltschaft und besorgt deren Aufgaben, „bis eine Bestellung gemäß
§ 4 erfolgt ist“. Vor dem Stichtag `offen`.
    @key 20000307/art1p9@LWI40005593/abs4 -/
def aufgabenBesorgtVon (d : Datum) (bestellt : Wertung) : Traeger :=
  if Datum.lt d fassungStichtag then .offen
  else match bestellt with
    | .ja => .neue
    | .nein => .bisherige
    | .offen => .offen

/-- Art. 1 § 8: Im Tätigkeitsbereich der Anwaltschaft sind keine Landesverwaltungsabgaben zu entrichten. Vor dem Stichtag `offen`.
    Ob die Beratung selbst etwas kostet, sagt das Gesetz nicht.
    @key 20000307/art1p8@LWI40005592/t1 -/
def verwaltungsabgabeFaellig (d : Datum) : Wertung :=
  if Datum.lt d fassungStichtag then .offen else .nein

/-- **Beispiel (Verzicht):** Eine Erklärung, die am 10. Mai 2027 einlangt, lässt die Person am 10. Mai noch im Amt (`ja`); am 11. Mai
ist sie es nicht mehr (`nein`). Vor dem Stichtag 19. August 2011 bleibt es `offen`. -/
theorem beispiel_wr_verzicht :
    verzichtImAmt ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ = .ja ∧
      verzichtImAmt ⟨2027, 5, 10⟩ ⟨2027, 5, 11⟩ = .nein ∧
      verzichtImAmt ⟨2027, 5, 10⟩ ⟨2011, 8, 18⟩ = .offen := by
  decide +kernel

/-- **Beispiel (Berichtsfrist, Werktag):** Der 30. September 2026 ist ein Mittwoch. Ein Bericht am 30. September ist rechtzeitig (`ja`), am
1. Oktober nicht (`nein`). -/
theorem beispiel_bericht_werktag :
    berichtRechtzeitig ⟨2026, 9, 30⟩ 2026 = .ja ∧
      berichtRechtzeitig ⟨2026, 10, 1⟩ 2026 = .nein := by
  decide +kernel

/-- **Beispiel (Berichtsfrist, Wochenende):** Der 30. September 2028 ist ein Samstag. Der Bericht am 2. Oktober 2028, einem Montag, ist
`offen`, weil die Verschiebung nicht geregelt ist; am 3. Oktober 2028 ist er `nein`. -/
theorem beispiel_bericht_wochenende :
    berichtRechtzeitig ⟨2028, 9, 30⟩ 2028 = .ja ∧
      berichtRechtzeitig ⟨2028, 10, 2⟩ 2028 = .offen ∧
      berichtRechtzeitig ⟨2028, 10, 3⟩ 2028 = .nein := by
  decide +kernel

/-- **Beispiel (Sonntag):** Der 30. September 2029 ist ein Sonntag: Der Montag ist `offen`, der Dienstag zu spät. -/
example : berichtRechtzeitig ⟨2029, 10, 1⟩ 2029 = .offen ∧ berichtRechtzeitig ⟨2029, 10, 2⟩ 2029 = .nein := by
  decide +kernel

/-- Die alte Anwaltschaft besorgt die Aufgaben, solange die Bestellung fehlt; ist sie erfolgt, die neue. -/
theorem uebergang_endet_mit_bestellung :
    aufgabenBesorgtVon ⟨2011, 8, 19⟩ .nein = .bisherige ∧ aufgabenBesorgtVon ⟨2026, 1, 1⟩ .ja = .neue ∧
      aufgabenBesorgtVon ⟨2026, 1, 1⟩ .offen = .offen ∧ aufgabenBesorgtVon ⟨2011, 8, 18⟩ .ja = .offen := by
  decide +kernel

/-- **Beispiel (Abgaben):** Seit 19. August 2011 keine Landesverwaltungsabgaben, davor `offen`. -/
theorem beispiel_wr_abgaben :
    verwaltungsabgabeFaellig ⟨2011, 8, 19⟩ = .nein ∧ verwaltungsabgabeFaellig ⟨2011, 8, 18⟩ = .offen := by
  decide +kernel

/-- **Beispiel (Grenzen):** Ohne Gesundheits- oder Pflegeangelegenheit nicht zuständig; die Berichtsfrist 2010 liegt vor der Fassung,
die von 2011 (Freitag, 30. September) ist die erste. Der Verzicht gilt am 19. August 2011 schon. -/
theorem beispiel_wr_grenzen :
    zustaendig ⟨2026, 12, 29⟩ .nein .ja = .nein ∧ berichtRechtzeitig ⟨2010, 9, 30⟩ 2010 = .offen ∧
      berichtRechtzeitig ⟨2011, 9, 30⟩ 2011 = .ja ∧ verzichtImAmt ⟨2011, 8, 19⟩ ⟨2011, 8, 19⟩ = .ja ∧
      zustaendig ⟨2011, 8, 19⟩ .ja .ja = .ja := by
  decide +kernel

/-- **Beispiel (Zuständigkeit):** Eine Beschwerde über ein Wiener Pflegeheim ist zuständig (`ja`). Außerhalb Wiens ist sie nicht zuständig
(`nein`). Vor dem 19. August 2011 bleibt es `offen`. -/
theorem beispiel_zustaendig :
    zustaendig ⟨2026, 12, 29⟩ .ja .ja = .ja ∧
      zustaendig ⟨2026, 12, 29⟩ .ja .nein = .nein ∧
      zustaendig ⟨2011, 8, 18⟩ .ja .ja = .offen := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000307/art1p2@LWI40005586/t1: Einleitung der Aufgabenliste.
@nicht-modelliert 20000307/art1p2@LWI40005586/z2-6: Aufklärung, Auskünfte, Anregungen, Empfehlungen und sonstige Aufgaben; ohne eigene Rechnung.
@nicht-modelliert 20000307/art1p4@LWI40005588/abs1: Bestellung für fünf Jahre nach Ausschreibung; der Beginn steht nicht im Text.
@nicht-modelliert 20000307/art1p4@LWI40005588/abs2/satz1: Die Funktion erlischt durch Tod, Zeitablauf oder Verzicht; nur der Verzicht hat einen Zeitpunkt (Satz 2), der Zeitablauf hängt am unbekannten Beginn.
@nicht-modelliert 20000307/art1p4@LWI40005588/abs3: Widerruf bei dauerhaft fehlender Eignung; Wertung der Landesregierung, Folge: Ende der Bestellung.
@nicht-modelliert 20000307/art1p6@LWI40005590/t1/satz2: Vorlage des Berichts an den Landtag ohne Frist.
@nicht-modelliert 20000307/art1p9@LWI40005593/abs1-3: Inkrafttreten und Außerkrafttreten des Gesetzes von 1992.
-/

end AustrianLawLean.WrPPAG.Anwaltschaft
