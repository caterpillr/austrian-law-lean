import AustrianLawLean.TKBG.Gruppen
import AustrianLawLean.TKBG.Besuchspflicht
import AustrianLawLean.KKBBG.Gruppen
import AustrianLawLean.KKBBG.Besuchspflicht
import AustrianLawLean.VbgKBBG.Besuchspflicht

/-!
# Fragen: Kinderbildung und Kinderbetreuung in den Ländern

Beispielfragen an die Module des Pakets Kinderbildungs- und -betreuungsgesetze (Tirol, Kärnten, Vorarlberg). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderbildung

/-! ## Tirol: Gruppengröße -/

open AustrianLawLean.TKBG.Gruppen in
/-- **Frage:** Darf eine Kindergartengruppe in Tirol mit 21 Kindern geführt werden?
    **Antwort:** Nein, nach der Grundregel: die Obergrenze des § 10 Abs 1 lit b ist 20. Ausnahmen können das ändern: Abs 4
    erlaubt eine vorübergehende Überschreitung um bis zu zwei Kinder, Abs 5 und 6 regeln Anzeige, Fristen und Genehmigungsfiktion
    dazu; siehe `TKBG.GruppenAusnahmen`. -/
theorem frage_tirol_kindergarten_21 : grundregelZulaessig .kindergarten 21 = false := by
  decide

open AustrianLawLean.TKBG.Gruppen in
/-- **Frage:** Darf eine Kinderkrippengruppe in Tirol mit sechs Kindern geführt werden, wenn drei Kinder unter neun
    Monaten sind (die zugleich drei Kinder unter eineinhalb Jahren sind)?
    **Antwort:** Offen, es hängt von der Lesart ab. Die Obergrenze 6 der Ausnahme in § 10 Abs 1 lit a ist eingehalten. Bleibt die
    Untergrenze „mindestens acht“ stehen (Lesart „nur die Obergrenze“, Lesart des Moduls), ist die Gruppe zu klein und nicht
    zulässig; ersetzt „abweichend davon“ die ganze Spanne (Lesart „ganze Spanne“), ist sie zulässig. Beide Ausgänge sind
    bewiesen. Der Wortlaut entscheidet das nicht, eine Entscheidung ist nicht gefunden (siehe Kopf des Moduls
    `TKBG/Gruppen`). Eine Genehmigung nach § 10 Abs 7 (Kleinkinderkrippengruppe mit fünf bis sieben Kindern) ist nicht
    modelliert. -/
theorem frage_tirol_krippe_sechs_kinder :
    krippeZulaessig .nurObergrenze 3 3 false 6 = false ∧ krippeZulaessig .ganzeSpanne 3 3 false 6 = true := by
  decide

/-! ## Tirol: Besuchspflicht und Entgelt -/

open AustrianLawLean.TKBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz in Tirol, das vor dem 1. September das fünfte Lebensjahr vollendet
    hat und im Folgejahr schulpflichtig wird, die Kindergartengruppe besuchen?
    **Antwort:** Ja, nach § 26 Abs 1 im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche (§ 26 Abs 2),
    sofern keine Ausnahme nach § 26 Abs 4 vorliegt (siehe `TKBG.Besuchsausnahmen`). -/
theorem frage_tirol_besuchspflicht_ja : besuchspflichtig ⟨true, true, true⟩ = true := by
  decide

open AustrianLawLean.TKBG.Besuchspflicht in
/-- **Frage:** Folgt aus § 40 Abs 1 TKBG, dass der Kindergartenbesuch für ein Kind entgeltfrei ist, das am 31. August vor dem
    Kindergartenjahr drei Jahre alt ist?
    **Antwort:** Nein, § 40 Abs 1 gilt erst ab dem vollendeten vierten Lebensjahr am 31. August, und dann nur im Ausmaß der
    Besuchspflicht. Ob sonst ein Entgelt verlangt werden darf, sagt die Bestimmung nicht. -/
theorem frage_tirol_entgelt_drei_jahre : entgeltfreiImAusmass 3 = false := by
  decide

/-! ## Kärnten: Gruppengröße und Besuchsverpflichtung -/

open AustrianLawLean.KKBBG.Gruppen in
/-- **Frage:** Darf in Kärnten eine allgemeine Kindergartengruppe im Kindergartenjahr 2029/30 mit 22 Kindern geführt
    werden?
    **Antwort:** Nein, nach der Grundregel: Nach § 10 Abs 2 lit a Z 4 in der Fassung ab 1. Januar 2027 (LKT40020078; in der Fassung bis 31. Dezember 2026 steht dieselbe Staffel) ist die Obergrenze für 2029/30 21;
    im Kindergartenjahr 2028/29 wären 22 Kinder noch zulässig. Ausnahmen können das ändern (siehe `KKBBG.GruppenAusnahmen`): Abs 4
    (Erhöhung um höchstens zwei Kinder auf Antrag, könnte 22 Kinder zulassen), Abs 5 (Genehmigung einer Gruppengröße von 27
    Kindern im Einzelfall) und Abs 6 (weitere Kinder während der Hauptferien). Die Staffel steht in beiden Fassungen (LKT40020077 bis 31. Dezember 2026, Nachfolgefassung ab 1. Januar 2027) (siehe Kopf des
    Moduls `KKBBG/Gruppen`). -/
theorem frage_kaernten_kindergarten_22_2029 : zulaessig 2029 .allgemeinerKindergarten 22 = some false := by
  decide

open AustrianLawLean.KKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz in Kärnten, das im Kindergartenjahr vor der Schulpflicht ist und für das
    keine Ausnahme nach § 21 Abs 2 vorliegt, einen Kindergarten besuchen?
    **Antwort:** Ja, nach § 21 Abs 1 während dieses Kindergartenjahres, mindestens an vier Tagen der Woche für 20 Stunden
    (§ 23 Abs 1; bewiesen ist hier nur die Pflicht, nicht der Umfang). -/
theorem frage_kaernten_besuchspflicht_ja : pflichtig ⟨true, true, false⟩ = true := by
  decide

open AustrianLawLean.KKBBG.Besuchspflicht in
/-- **Frage:** Folgt aus § 21 Abs 5 K-KBBG, dass der Kindergartenbesuch bis 20 Stunden in der Woche auch außerhalb des
    verpflichtenden Kindergartenjahres beitragsfrei ist?
    **Antwort:** Nein, § 21 Abs 5 gilt nur im Rahmen des verpflichtenden Kindergartenjahres. Ob außerhalb ein Beitrag
    erhoben werden darf, regelt diese Bestimmung nicht (das Modell sagt dazu nichts); `0` heißt hier nur: keine Stunde
    ist nach § 21 Abs 5 beitragsfrei. -/
theorem frage_kaernten_beitrag_ausserhalb : beitragsfreieStunden false 20 = 0 := by
  decide

open AustrianLawLean.KKBBG.Besuchspflicht in
/-- **Frage:** Verliert ein Kind in Kärnten im verpflichtenden Kindergartenjahr die Beitragsfreiheit, wenn es 25 statt
    20 Stunden in der Woche im Kindergarten ist?
    **Antwort:** Nein, nach der Lesart des Moduls (siehe Kopf von `KKBBG/Besuchspflicht`): 20 Wochenstunden bleiben
    nach § 21 Abs 5 beitragsfrei; nur für die fünf Stunden darüber schließt die Bestimmung einen Elternbeitrag nicht
    aus (Gegenlesart: Die 20 Stunden sind Bedingung der Freiheit, wer mehr besucht, verliert sie ganz; dazu keine
    Entscheidung gefunden). Entgelte für Mahlzeiten, Spezialangebote, Ferienbetreuung und Material schließt Abs 5 Satz 2 ohnehin nicht aus. -/
theorem frage_kaernten_beitrag_25_stunden : beitragsfreieStunden true 25 = 20 := by
  decide

/-! ## Vorarlberg: Besuchspflicht und Entgelt -/

open AustrianLawLean.VbgKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind in Vorarlberg, das am 31. August vor dem Betreuungsjahr vier Jahre alt ist und bei dem ein Sprachförderbedarf festgestellt ist oder festgestellt wird,
    eine Kindergartengruppe besuchen?
    **Antwort:** Ja, nach § 26 Abs 1 lit b, im Ausmaß von 20 Stunden an mindestens vier Werktagen (§ 26 Abs 2, Lesart Mindestmaß; bewiesen ist hier nur die Pflicht, nicht der Umfang), sofern das Kind nicht vorzeitig die Schule besucht und keine Ausnahme nach § 26 Abs 3 vorliegt. -/
theorem frage_vorarlberg_vier_jahre_sprachbedarf : besuchspflichtig ⟨4, false, true, false⟩ = true := by
  decide

open AustrianLawLean.VbgKBBG.Besuchspflicht in
/-- **Frage:** Folgt aus § 27 Abs 1 Vbg. KBBG, dass der Besuch einer Kindergartengruppe für ein fünfjähriges Kind in einer
    privaten Einrichtung entgeltfrei ist?
    **Antwort:** Nein, § 27 Abs 1 gilt nur für Einrichtungen, deren Rechtsträger eine Gebietskörperschaft ist; ob
    sonst ein Entgelt verlangt werden darf, sagt diese Bestimmung nicht. -/
theorem frage_vorarlberg_privat_fuenf_jahre : entgeltfreiImAusmass false 5 = false := by
  decide

end AustrianLawLean.Fragen.Kinderbildung
