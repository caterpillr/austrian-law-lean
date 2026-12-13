import AustrianLawLean.OoeGVG.Genehmigung
import AustrianLawLean.BglGVG.Genehmigung
import AustrianLawLean.NoeGVG.Genehmigung
import AustrianLawLean.KGVG.Genehmigung

/-!
# Fragen: Landes-Grundverkehrsgesetze (Oberösterreich, Burgenland, Niederösterreich, Kärnten)

Beispielfragen an die Module der Landes-Grundverkehrsgesetze. Die Antworten gelten nur im Modell: Die Tatsachen sind
Eingaben, die Wertungen (Parameter vom Typ `Wertung`) sind ausdrücklich angegeben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundverkehr4

open AustrianLawLean.Grundlagen.Wertung

/-! ## Oberösterreich -/

open AustrianLawLean.OoeGVG.Genehmigung in
/-- **Frage:** Kauft jemand in Oberösterreich einen 800 m² großen Acker, der an seine eigene Wiese angrenzt, und
    hat er in den letzten zehn Jahren keinen anderen Zukauf getätigt: braucht er eine Genehmigung?
    **Antwort:** Nein, nach § 4 Abs 1 lit e Oö. GVG 1994 ist der Erwerb bis 1.000 m² innerhalb von zehn Jahren
    genehmigungsfrei, wenn die Grundstücke angrenzen (Annahme: kein anderer Eigentümer hat den Tatbestand schon genutzt). -/
theorem frage_ooe_angrenzend_800 :
    ausnahmeFestgestellt
      { art := .eigentum, landForstlich := true, freigebiet := false, anMiteigentuemer := false,
        fuehrtNichtZurTeilung := false, ehegattenOderPartner := false, betriebAnNaheAngehoerige := false,
        flaecheZehnJahre := 800, angrenzend := true, anderenBereitsGenutzt := false } = true := by
  decide

open AustrianLawLean.OoeGVG.Genehmigung in
/-- **Frage:** Ein Zweitwohnungskäufer will in Oberösterreich ein Baugrundstück im Vorbehaltsgebiet als Freizeitwohnsitz
    kaufen; die Ortslage hat laut Verordnung die Voraussetzungen des § 6 Abs 1 Z 2 und 3 nicht. Ist der Kauf unzulässig?
    **Antwort:** Nein, dann ist nach § 7 Abs 3 zu genehmigen (Annahme: diese Einzelfallbeurteilung ist mit `ja` eingegeben; die Vorbehaltsverordnung selbst ist eine Tatsache). -/
theorem frage_ooe_freizeit_ortslage :
    freizeitErgebnis
      { baugrundstueck := true, vorbehaltsgebiet := true, freizeitzweck := true, art := .eigentum,
        zweitwohnungsgebiet := false, naheAngehoerige := false, zehnJahreEigentum := false,
        fuenfJahreFreizeit := false } .ja = .genehmigen := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BglGVG.Genehmigung in
/-- **Frage:** Ein Bauer verpachtet im Burgenland 4 ha Acker an einen Nachbarn; die Pacht dauert zehn Jahre. Braucht es
    dafür eine Genehmigung?
    **Antwort:** Nein, nach § 4 Abs 1 Z 4 Bgld. GVG 2007 nur dann, wenn die überlassene Fläche fünf ha überschreitet
    (Annahme: die 4 ha sind die einzige Überlassung, keine früheren Flächen werden hinzugerechnet). -/
theorem frage_bgld_pacht_vier_ha :
    genehmigungspflichtFestgestellt
      { art := .bestand, landwirtschaftlich := true, ueberlassungM2 := 40000, gesetzlicheErbin := false,
        aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
        bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false } = false := by
  decide

open AustrianLawLean.BglGVG.Genehmigung in
/-- **Frage:** Ein Ehepaar verkauft im Burgenland einen Acker an den Sohn, der gesetzlicher Erbe ist. Ist das
    genehmigungsfrei?
    **Antwort:** Ja, nach § 5 Abs 1 Z 1 Bgld. GVG 2007 (Annahme: der Sohn ist unmittelbar gesetzlicher Erbe). -/
theorem frage_bgld_sohn_erbe :
    ergebnis
      { art := .eigentum, landwirtschaftlich := true, ueberlassungM2 := 0, gesetzlicheErbin := true,
        aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
        bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false } {} = .frei := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.NoeGVG.Genehmigung in
/-- **Frage:** Eine Familie will in Niederösterreich einen Acker von 3.001 m² kaufen. Braucht sie eine Genehmigung,
    wenn es keine weiteren Ausnahmen gibt?
    **Antwort:** Ja, nach § 5 Abs 1 Z 7 NÖ GVG 2007 ist ein Eigentumserwerb nur bis 3.000 m² genehmigungsfrei. -/
theorem frage_noe_eigentum_3001 :
    genehmigungspflichtFestgestellt
      { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
        angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 3001, weinbauflur := false,
        ueberlassungM2 := 0, agrarbehoerde := false } = true := by
  decide

open AustrianLawLean.NoeGVG.Genehmigung in
/-- **Frage:** Ein Gewerbebetrieb in Niederösterreich kauft 5.000 m² Acker, will dort eine Halle bauen und zahlt einen
    überhöhten Preis. Wird die Genehmigung erteilt?
    **Antwort:** Nein, nach § 6 Abs 2 Z 4 NÖ GVG 2007 ist die Genehmigung nicht zu erteilen, wenn die Gegenleistung den
    ortsüblichen Verkehrswert ohne ausreichende Begründung erheblich übersteigt (Annahme: der Preis ist als Versagungsgrund
    eingegeben). -/
theorem frage_noe_ueberhoehter_preis :
    ergebnis
      { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
        angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false,
        ueberlassungM2 := 0, agrarbehoerde := false }
      { gewerblich := .ja, preisUeberhoeht := .ja } = .versagen := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KGVG.Genehmigung in
/-- **Frage:** Ein Käufer in Kärnten kauft 501 m² Grund zur Arrondierung seines Hofes. Ist das genehmigungsfrei?
    **Antwort:** Nein, nach § 8 Abs 3 lit b K-GVG 2002 bleibt der Arrondierungskauf bis 500 m² in zehn Jahren
    genehmigungsfrei; 501 m² sind es nicht mehr (Annahme: der Käufer ist schon Eigentümer, und der Kauf dient nur der Arrondierung). -/
theorem frage_ktn_arrondierung_501 :
    ausnahmeFestgestellt
      { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
        oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := true,
        arrondierungM2 := 501 } = false := by
  decide

open AustrianLawLean.KGVG.Genehmigung in
/-- **Frage:** Ein Kärntner Ackerkauf, bei dem der Käufer den Acker spekulativ mit Gewinn weiterverkaufen will: darf die
    Genehmigung erteilt werden?
    **Antwort:** Nein, nach § 10 Abs 2 lit k K-GVG 2002 widerspricht der Erwerb jedenfalls dem Interesse (Annahme: die
    Spekulationsabsicht ist offensichtlich, also als `ja` eingegeben; keine Ausnahme nach § 8 Abs 2 oder 3 greift). -/
theorem frage_ktn_spekulation :
    ergebnis
      { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
        oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
        arrondierungM2 := 0 }
      { interesseNichtWidersprochen := .ja, spekulativ := .ja } = .versagen := by
  decide

end AustrianLawLean.Fragen.Grundverkehr4
