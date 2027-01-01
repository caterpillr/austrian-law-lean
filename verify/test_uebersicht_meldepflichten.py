#!/usr/bin/env python3
"""Die Zellen der Seite site/meldepflichten.md gegen das Lean-Modul `Meldepflichten/Uebersicht.lean` (Fristen der Zeilen, die
Aussagen aller Sätze wörtlich) und
gegen die hier festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen. `--summen` druckt neue Prüfsummen."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/meldepflichten.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Meldepflichten/Uebersicht.lean").read_text(encoding="utf-8")
KOPF = "| Was ist passiert | Wem melden | Bis wann | Wer muss | Gesetz und Modell |"
ABSCHNITTE = ["Umzug", "Kind", "Heirat, Scheidung, Name", "Arbeit und Krankheit", "Änderungen bei Leistungen", "Todesfall",
              "Fund, Schenkung, Verlust", "Haus und Wohnung", "Jagd", "Fischen", "Wald", "Stiftungen", "Weinbau", "Bienen"]
ZEILEN_JE_ABSCHNITT = [11, 20, 8, 51, 14, 19, 27, 5, 10, 4]

# (Abschnitt, Zeile in diesem Abschnitt ab 1) → (Satz des Moduls, was er enthalten muss, was in „Bis wann“ stehen muss).
# Zeilen ohne Eintrag stützen sich nur auf den RIS-Verweis (siehe SOLL_NUR_RIS).
AUS_MODUL = {
    (0, 1): ("umzug_anmelden", "(10 + 3) = .rechtzeitig", "innerhalb von drei Tagen"),
    (0, 2): ("umzug_abmelden", "(10 - 3) = true", "drei Tage davor bis drei Tage danach"),
    (0, 3): ("umzug_ummelden", "⟨2027, 4, 10⟩ = .ja", "binnen eines Monats"),
    (0, 4): ("umzug_unterkunftgeber", ".tage 14", "binnen 14 Tagen"),
    (0, 5): ("umzug_auto", ".anzeigen (.wochen 1)", "binnen einer Woche"),
    (0, 6): ("umzug_auto", "true false = .abmelden", "Eine Frist nennt die Bestimmung nicht"),
    (0, 7): ("umzug_orf", "some .unverzueglich", "unverzüglich"),
    (0, 8): ("umzug_ams", "tagNr 2026 12 14", "spätestens eine Woche"),
    (0, 9): ("umzug_versicherung", ".wochen 2", "binnen zwei Wochen"),
    (0, 10): ("umzug_schule", ".unverzueglich", "unverzüglich"),
    (0, 11): ("umzug_auslandsauto", "⟨2027, 4, 11⟩ = some .nein", "binnen eines Monats"),
    (1, 1): ("kind_anzeige", "100 + 7", "eine Woche nach der Geburt"),
    (1, 2): ("kind_vornamen", "= 40", "40 Tagen"),
    (1, 3): ("kind_meldezettel", "(10 + 3) = .rechtzeitig", "innerhalb von drei Tagen"),
    (1, 4): ("kind_familienbeihilfe", "100 - 60", "fünf Jahre"),
    (1, 5): ("kind_kbg", "fruehesterBeginn 182 = 0", "182 Tage"),
    (1, 6): ("kind_familienzeit", "antragRechtzeitig 122 = false", "121 Tagen"),
    (1, 7): ("kind_papamonat", ".monate 3", "drei Monate"),
    (1, 8): ("kind_karenz", ".wochen 8", "8 Wochen nach der Geburt"),
    (1, 9): ("kind_karenz_teilen", "monateVorEnde 3", "drei Monate vor Ende"),
    (1, 10): ("kind_erhoehte_beihilfe", "true false .ja 12 60", "fünf Jahre"),
    (1, 11): ("kind_fruehkarenz_steiermark", "⟨2027, 5, 15⟩ = .ja", "zwei Monate vor"),
    (1, 12): ("kind_fruehkarenz_salzburg", "⟨2027, 4, 12⟩ = some .ja", "eine Woche vor"),
    (1, 13): ("kind_tirol_anmeldung", "⟨2027, 4, 30⟩, true, .anmeldung, false⟩ = .imFenster", "bis 30. April"),
    (1, 14): ("kind_fruehkarenz_salzburg_land", "⟨2026, 3, 1⟩ = .nein", "zwei Monate vor"),
    (1, 15): ("kind_tageseltern_salzburg", "⟨2027, 4, 2⟩ = true", "im Vorhinein"),
    (1, 16): ("kind_salzburg_genehmigung_antrag", "⟨2027, 4, 2⟩ .nein .nein = some .nein", "fünf Monate vorher"),
    (1, 17): ("kind_tageseltern_grundausbildung", "some ⟨some ⟨2028, 1, 4⟩, 2⟩", "unverzüglich"),
    (1, 18): ("kind_salzburg_wiederaufnahme", "⟨2032, 3, 16⟩ true = some .nein", "binnen fünf Jahren"),
    (1, 19): ("kind_pflegekind_anzeige_ktn", "= some .unverzueglich", "unverzüglich"),
    (1, 20): ("kind_krankheit_kaernten", "false true = true", "unverzüglich"),
    (2, 1): ("heirat_melderegister", "false = none", "Sie melden nichts"),
    (2, 2): ("heirat_melderegister", "some (.monate 1)", "binnen eines Monats"),
    (2, 3): ("heirat_auto", "= .keine", "Keine Anzeige"),
    (2, 4): ("heirat_reisepass", "eintragungUnrichtig := true", "zu entziehen"),
    (2, 5): ("familienbeihilfe_meldefrist", "tagNr 2026 12 4", "binnen eines Monats"),
    (2, 6): ("heirat_pension", ".wochen 2", "binnen zwei Wochen"),
    (2, 7): ("verlust_unverzueglich", "NAG.Meldungen.verlustFrist = .unverzueglich", "unverzüglich"),
    (2, 8): ("heirat_gemeindedienst_steiermark", "⟨2027, 3, 16⟩ = some .nein", "binnen zwei Wochen"),
    (3, 1): ("arbeit_krankmeldung", "meldeFrist = .unverzueglich", "ohne Verzug"),
    (3, 2): ("arbeit_schwanger", ".unverzueglich", "bekannt ist"),
    (3, 3): ("arbeit_achtwochen", "⟨2026, 12, 22⟩ = true", "vierten Woche"),
    (3, 4): ("arbeit_zuverdienst", "false .ja = .nein", "unverzüglich"),
    (3, 5): ("arbeit_aenderung", "tagNr 2026 12 14", "binnen einer Woche"),
    (3, 6): ("arbeit_ausland", "tagNr 2026 12 14", "spätestens binnen einer Woche"),
    (3, 7): ("arbeit_selbstaendig", "some (.monate 1)", "binnen einem Monat"),
    (3, 8): ("arbeit_unfall", "beinaheunfallNichtGemeldet = true", "unverzüglich"),
    (3, 9): ("arbeit_unfallversicherung", "= ⟨2027, 3, 15⟩", "binnen fünf Tagen"),
    (3, 10): ("arbeit_sicherheitsvertrauensperson", "⟨11, false⟩ = true", "die Namen mitteilen"),
    (3, 11): ("arbeit_gefaehrliche_stoffe", ".dreissigTageVorher", "30 Tage vorher"),
    (3, 12): ("arbeit_asbest", ".nein .ja .ja = .ja", "vor Beginn jeder solchen Arbeit"),
    (3, 13): ("arbeit_keime_zwischenfall", ".drei .ja = .ja", "Eine Frist nennt die Verordnung nicht"),
    (3, 14): ("arbeit_stoffe_neu_melden", ".ja .ja = .ja", "neu melden"),
    (3, 15): ("arbeit_nachweis_entzug", "true .ja = .ja", "Eine Frist nennt das Gesetz nicht"),
    (3, 16): ("arbeit_baustelle", "= ⟨2027, 4, 5⟩", "spätestens eine Woche vor dem Beginn"),
    (3, 17): ("arbeit_schwerer_unfall", ".schwererArbeitsunfall false = true", "sofort"),
    (3, 18): ("arbeit_dienstreise_erkrankung", "⟨2026, 12, 2⟩ = .ja", "binnen einem Monat"),
    (3, 19): ("arbeit_ooe_bescheinigung", "bescheinigungNoetig true 4 false = true", "zumutbaren Zeitraumes"),
    (3, 20): ("arbeit_ooe_nebenbeschaeftigung", "[40001] false = some true", "vor der Aufnahme"),
    (3, 21): ("arbeit_ziviltechniker_ruhen", "⟨2027, 3, 16⟩ = some .nein", "innerhalb von zwei Wochen"),
    (3, 22): ("arbeit_ziviltechniker_ruhen", "⟨2027, 3, 15⟩ = some .ja", "innerhalb von zwei Wochen"),
    (3, 23): ("arbeit_ziviltechniker_vertretung", "⟨2028, 3, 2⟩ = some true", "ein Jahr überschreitet"),
    (3, 24): ("arbeit_ziviltechniker_sitz", "⟨2027, 3, 16⟩ = some .nein", "innerhalb von zwei Wochen"),
    (3, 25): ("arbeit_ziviltechniker_wiederaufnahme", "⟨2027, 3, 1⟩ = some .ja", "vorher anzeigen"),
    (3, 26): ("arbeit_wien_kindergarten_verdacht", ".betreuungsperson .verdachtKindeswohl = true", "unverzüglich"),
    (3, 27): ("arbeit_wien_kindergarten_aenderung", ".traeger .leitungGeaendert = true", "unverzüglich anzeigen"),
    (3, 28): ("arbeit_wien_kindergarten_ueberschreitung", ".voruebergehendZulaessig", "unverzüglich anzeigen"),
    (3, 29): ("arbeit_selbstanmelden", "false true false false = true", "vor Arbeitsantritt"),
    (3, 30): ("arbeit_freiwillig_aenderung", "⟨2027, 3, 8⟩ = .ja", "binnen einer Woche"),
    (3, 31): ("arbeit_beitragsgrundlage_meldung", "= ⟨2027, 4, 15⟩", "15. des Folgemonats"),
    (3, 32): ("arbeit_anmeldung", "⟨2027, 3, 3⟩ = .nein", "vor Arbeitsantritt"),
    (3, 33): ("arbeit_abmeldung", "⟨2027, 3, 9⟩ = .nein", "binnen sieben Tagen"),
    (3, 34): ("arbeit_aenderung_dienstgeber", "⟨2027, 3, 9⟩ = .nein", "binnen sieben Tagen"),
    (3, 35): ("arbeit_abschrift", "abschriftWeitergabe true .ja = .ja", "unverzüglich"),
    (3, 36): ("arbeit_auskunft", "⟨2027, 3, 16⟩ = .nein", "binnen 14 Tagen"),
    (3, 37): ("arbeit_sbg_pflegekarenz_wegfall", "⟨2026, 3, 17⟩ = .nein", "binnen zwei Wochen"),
    (3, 38): ("arbeit_sbg_hospiz_wegfall", "⟨2026, 5, 19⟩ = .nein", "binnen zwei Wochen"),
    (3, 39): ("arbeit_gewebe_reaktion", "true false true .ja = some [.entnahmeeinrichtung]", "unverzüglich"),
    (3, 40): ("arbeit_tbc_meldung", "⟨2027, 3, 4⟩ = .ja", "drei Tagen"),
    (3, 41): ("arbeit_aids_meldung", "⟨2027, 3, 8⟩ = .ja", "einer Woche"),
    (3, 42): ("arbeit_psychotherapie_ende", "⟨2027, 2, 13⟩ = some .nein", "binnen eines Monats"),
    (3, 43): ("arbeit_psychotherapie_dienstleistung", "⟨2028, 2, 2⟩ false = some .nein", "vor der ersten Tätigkeit"),
    (3, 44): ("arbeit_tanzschule_ruhen_stmk", "⟨2027, 3, 23⟩ = some .nein", "binnen drei Wochen"),
    (3, 45): ("arbeit_karenz_pflege_ooe", "⟨2027, 3, 16⟩ = some .nein", "zwei Wochen"),
    (3, 46): ("arbeit_umweltschaden", ".rahmenBisZu 3500", "unverzüglich"),
    (3, 47): ("arbeit_bgld_buchmacher_anzeige", "(48 * 60) = some true", "48 Stunden vor"),
    (3, 50): ("arbeit_heilvorkommen_indikationen", "⟨2027, 7, 12⟩ = some .ja", "binnen sechs Monaten"),
    (3, 51): ("arbeit_heilvorkommen_indikationen_tir", "⟨2027, 9, 2⟩ = some .ja", "mindestens sechs Monate vorher"),
    (4, 1): ("familienbeihilfe_meldefrist", "tagNr 2026 12 4", "binnen eines Monats"),
    (4, 2): ("leistungen_kbg", "+ 14) .ja = .ja", "zwei Wochen nach dem Ereignis"),
    (4, 3): ("leistungen_pflegegeld", "tagNr 2026 12 30", "binnen vier Wochen"),
    (4, 4): ("leistungen_pension", ".tage 7", "binnen sieben Tagen"),
    (4, 5): ("leistungen_ausgleichszulage", ".erwerb = .tage 7", "binnen zwei Wochen"),
    (4, 6): ("leistungen_studienbeihilfe", ".wochen 2", "binnen zwei Wochen"),
    (4, 7): ("aenderung_sozialhilfe_salzburg", "true false true = true", "unverzüglich"),
    (4, 8): ("aenderung_sozialhilfe_noe", "⟨2027, 1, 25⟩ .ja = some .ja", "binnen zwei Wochen"),
    (4, 9): ("aenderung_buag_ueberbrueckung", "neuerlicherBezugRechtzeitig", "drei Arbeitstage"),
    (4, 10): ("leistungen_stmk_kostenzuschuss", "false = .offen", "unverzüglich"),
    (4, 11): ("leistungen_selbstversicherung_kindpflege", "⟨2027, 3, 16⟩ = .nein", "binnen zwei Wochen"),
    (4, 12): ("leistungen_selbstversicherung_pflege", "⟨2027, 3, 16⟩ = .nein", "binnen zwei Wochen"),
    (4, 13): ("leistungen_wohnunterstuetzung_stmk", "⟨2027, 1, 26⟩ = some .nein", "innerhalb von zwei Wochen"),
    (4, 14): ("aenderung_kffg", "⟨2027, 2, 9⟩ = some .nein", "spätestens vier Wochen"),
    (5, 1): ("tod_anzeige", "werktagMoFr", "folgenden Werktag"),
    (5, 3): ("tod_auto", "todFrist = none", "Eine Frist nennt die Bestimmung nicht"),
    (5, 4): ("tod_waffen", "some .unverzueglich", "unverzüglich"),
    (5, 5): ("tod_kind", "+ 31)", "31 Tagen"),
    (5, 6): ("tod_miete", "verzichtetBinnen14Tagen := true", "binnen 14 Tagen"),
    (5, 7): ("tod_lebensversicherung", "⟨2026, 10, 10⟩ false = .nein", "binnen drei Tagen"),
    (5, 8): ("tod_noe", "true true = some false", "unverzüglich"),
    (5, 9): ("tod_ooe", ".leitungEinrichtung", "unverzüglich"),
    (5, 10): ("tod_sbg", ".angehoerigeImHaushalt", "unverzüglich"),
    (5, 11): ("tod_vbg", ".unverzueglich", "unverzüglich"),
    (5, 12): ("tod_noe_bestattung", "some .naheAngehoerige", "vorher"),
    (5, 13): ("tod_noe_denkmal", "⟨2026, 3, 31⟩ = some .nein", "vier Wochen"),
    (5, 14): ("tod_bgld_grabarbeit", "true true false = some false", "vorher anmelden"),
    (5, 15): ("tod_stmk", ".anstaltsleitung = some .ja", "unverzüglich"),
    (5, 16): ("tod_ktn", "some (.gruppe .angehoerige)", "unverzüglich"),
    (5, 17): ("tod_stmk_totgeburt", "true true true = some true", "unverzüglich"),
    (5, 18): ("tod_stmk_ueberfuehrung", "⟨true, false, false, false⟩", "eine Frist nennt das Gesetz nicht"),
    (6, 1): ("fund_anzeige", "1001 false false = true", "10 Euro"),
    (6, 2): ("fund_schenkung", "tagNr 2026 4 15", "drei Monaten"),
    (6, 3): ("verlust_unverzueglich", "FSG.Meldungen.verlustFrist = .unverzueglich", "höchstens acht Wochen"),
    (6, 4): ("verlust_unverzueglich", "KFG.Meldungen.verlustFrist = .unverzueglich", "unverzüglich"),
    (6, 5): ("verlust_zulassungsschein", "neuBeantragen ⟨true, false, false⟩ = true", "unverzüglich einen neuen beantragen"),
    (6, 6): ("verlust_unverzueglich", "vorlageZurEntwertung true = true", "zur Entwertung vorlegen"),
    (6, 7): ("fund_passverlust", "verlustBekanntgeben", "Verlust bekannt geben"),
    (6, 8): ("verlust_unverzueglich", "NAG.Meldungen.verlustFrist", "unverzüglich"),
    (6, 9): ("verlust_unverzueglich", "WaffG.Meldungen.verlustFrist", "unverzüglich"),
    (6, 10): ("fund_schaden", ".unverzueglich", "unverzüglich"),
    (6, 11): ("fund_doppelversicherung", "false true true = false", "unverzüglich, mit Namen und Versicherungssumme"),
    (6, 12): ("fund_verkauf", "VersVG.Transport.mussMelden .verkauf = some false", "Nicht nötig bei Ware mit Transportversicherung"),
    (6, 13): ("fund_brand", "⟨2026, 10, 9⟩ false = .nein", "binnen drei Tagen"),
    (6, 14): ("fund_hagel", "⟨2026, 7, 13⟩ false = .nein", "binnen vier Tagen"),
    (6, 15): ("fund_tier", "true false true = true", "unverzüglich, sobald Sie davon wissen"),
    (6, 16): ("fund_schiff", "true true false = true", "auch wenn Sie selbst nichts bekommen"),
    (6, 17): ("fund_haftpflicht", "⟨2026, 10, 14⟩ false = .nein", "binnen einer Woche absenden"),
    (6, 18): ("fund_geschaedigt", "⟨2026, 10, 21⟩ ⟨2026, 10, 21⟩ false (.text true) = .nein", "binnen zwei Wochen ankommen"),
    (6, 19): ("fund_unfall", "⟨2026, 9, 2⟩, false, false, false, false⟩ = some .nein", "meist binnen 15 Monaten"),
    (6, 20): ("fund_waffe", "⟨2027, 3, 4⟩ .ja = .nein", "spätestens binnen zwei Tagen"),
    (6, 21): ("waffe_weitergegeben", "geborgt 4).pflicht = .beideMelden", "schriftlich"),
    (6, 22): ("waffe_weitergegeben", "aufReise.melden = .nein", "Für eine Reise melden Sie nichts"),
    (6, 23): ("waffe_griffstueck", "⟨2027, 4, 29⟩ = .nein", "bis 28. April 2027"),
    (6, 24): ("unfall_geborgtes_auto", "unfallMelden false none = true", "unverzüglich"),
    (6, 25): ("unfall_blechschaden", ".zettelAmFahrzeug, amtlicheAufnahme := false }).polizeiOhneAufschub = .ja", "ohne unnötigen Aufschub"),
    (6, 26): ("umbau_auto", "KFG.Tuning.mussAnzeigen true .spaetererKaeufer = .nein", "unverzüglich"),
    (6, 27): ("verkauf_umgebautes_auto", "KFG.Typenschein.beimVerkauf true = .abliefern", "vor dem Verkauf"),
    (7, 1): ("haus_rauchfang_bekanntgabe_noe", "true false .nein = some .nein", "unverzüglich"),
    (7, 2): ("haus_rauchfang_bekanntgabe_ooe", "anzeigePflicht false true = true", "unverzüglich"),
    (7, 3): ("haus_rauchfang_nichtbenuetzung_noe", "true false = some false", "schriftlich anzeigen"),
    (7, 4): ("haus_aufzug_unfall_ktn", "false true false = some ⟨true, true, true⟩", "unverzüglich"),
    (7, 5): ("haus_pflegeeinrichtung_ooe", "⟨2027, 3, 1⟩ ⟨2027, 1, 5⟩ = some .nein", "acht Wochen"),
    (8, 1): ("jagd_abschuss_stmk", "⟨2026, 11, 5⟩ = some .nein", "sieben Werktagen"),
    (8, 2): ("jagd_abschuss_tirol", "⟨2026, 10, 13⟩ = some .nein", "zehn Tagen"),
    (8, 3): ("jagd_abschuss_sbg", "⟨2026, 9, 8⟩ = some .nein", "fünf Tagen"),
    (8, 4): ("jagd_abschuss_ktn", "⟨2026, 9, 9⟩ false = some .nein", "einer Woche"),
    (8, 5): ("jagd_krankes_wild_sbg", "some [.hegemeister, .jagdbehoerde]", "unverzüglich"),
    (8, 6): ("jagd_krankes_wild_ktn", "some [.bezirksverwaltungsbehoerde, .bezirksjaegermeister]", "unverzüglich"),
    (8, 7): ("jagd_abschuss_ooe", "⟨2027, 10, 16⟩ = some .nein", "binnen zwei Wochen"),
    (8, 8): ("jagd_abschuss_vbg", "⟨2027, 10, 12⟩ = some .nein", "binnen einer Woche"),
    (8, 9): ("jagd_unverzueglich_noe", "true false true = [.abschussliste, .bezirksverwaltungsbehoerde]", "unverzüglich"),
    (8, 10): ("jagd_unverzueglich_bgld", "true = [.abschussliste, .bezirksverwaltungsbehoerde]", "unverzüglich"),
    (9, 1): ("fischen_fangverzeichnis_sbg", "⟨2028, 2, 1⟩ = some .nein", "bis spätestens 31. Jänner"),
    (9, 2): ("fischen_ausfang_gast_sbg", "true true false = some false", "nach Beendigung des Fischfanges"),
    (9, 3): ("fischen_verstaendigung_vbg", "eingefriedet := true } = some .nein", "vorher verständigen"),
    (9, 4): ("fischen_jahreslizenz_tir", "⟨2027, 1, 16⟩ = some .nein", "bis 15. Jänner"),
}
# Zeilen ohne Satz im Übersichtsmodul: nur der RIS-Verweis, ohne Modell.
SOLL_NUR_RIS = {(3, 48), (3, 49), (5, 2), (5, 19)}

# Die Aussagen aller Sätze wörtlich (Leerraum zusammengezogen): Wer eine Konjunktion streicht oder ändert, fällt hier auf.
SOLL_SAETZE = {
    "arbeit_heilvorkommen_indikationen": "KHKG.Heilvorkommen.meldungRechtzeitig ⟨2027, 1, 12⟩ true ⟨2027, 7, 12⟩ = some .ja ∧ NoeHKG.Heilvorkommen.indikationenAnzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = some .nein ∧ SbgHKG.Heilvorkommen.indikationenAnzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = some .nein",
    "arbeit_heilvorkommen_indikationen_tir": "TirHKG.Heilvorkommen.indikationenAnzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ = some .ja ∧ TirHKG.Heilvorkommen.indikationenAnzeigeRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 9, 2⟩ = some .nein",
    "arbeit_bgld_buchmacher_anzeige": 'BgldWettGebG.anzeigeRechtzeitig ⟨2026, 12, 29⟩ (48 * 60) = some true ∧ BgldWettGebG.anzeigeRechtzeitig ⟨2026, 12, 29⟩ (48 * 60 - 1) = some false',
    "aenderung_kffg": "KFFG.Familienzuschuss.meldungHoechstfristGewahrt ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = some .ja ∧ KFFG.Familienzuschuss.meldungHoechstfristGewahrt ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein",
    "arbeit_tbc_meldung": "TBG.Meldeverordnung.meldung ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = .ja ∧ TBG.Meldeverordnung.meldung ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .nein",
    "arbeit_aids_meldung": "AIDSG.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ AIDSG.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein",
    "arbeit_selbstanmelden": "ASVG.Dienstgeber35.dienstnehmerMeldetSelbst false true false false = true ∧ ASVG.Dienstgeber35.dienstnehmerMeldetSelbst false false false true = true ∧ ASVG.Dienstgeber35.dienstnehmerMeldetSelbst true false false false = true ∧ ASVG.Dienstgeber35.dienstnehmerMeldetSelbst false true true false = false ∧ ASVG.Dienstgeber35.meldetSelbst36 true false = true ∧ ASVG.Dienstgeber35.meldetSelbst36 false true = true",
    "arbeit_freiwillig_aenderung": "ASVG.Dienstgeber35.aenderungFreiwilligRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ ASVG.Dienstgeber35.aenderungFreiwilligRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein",
    "arbeit_anmeldung": "ASVG.Dienstgebermeldung34.anmeldungVorArbeitsantritt ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .ja ∧ ASVG.Dienstgebermeldung34.anmeldungVorArbeitsantritt ⟨2027, 3, 2⟩ ⟨2027, 3, 3⟩ = .nein",
    "arbeit_abmeldung": "ASVG.Dienstgebermeldung34.abmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ ASVG.Dienstgebermeldung34.abmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein",
    "arbeit_aenderung_dienstgeber": "ASVG.Dienstgebermeldung34.aenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ ASVG.Dienstgebermeldung34.aenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein",
    "arbeit_abschrift": "ASVG.Dienstgebermeldung34.abschriftWeitergabe true .ja = .ja ∧ ASVG.Dienstgebermeldung34.abschriftWeitergabe false .nein = .nein",
    "arbeit_auskunft": "ASVG.Auskunft42.auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ ASVG.Auskunft42.auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein",
    "arbeit_beitragsgrundlage_meldung": "ASVG.Dienstgebermeldung34.mbgmEnde 2027 3 none = ⟨2027, 4, 15⟩ ∧ ASVG.Dienstgebermeldung34.mbgmEnde 2027 3 (some ⟨2027, 3, 16⟩) = ⟨2027, 5, 15⟩ ∧ ASVG.Dienstgebermeldung34.vorschreibeEnde 2027 3 = ⟨2027, 4, 7⟩",
    "leistungen_wohnunterstuetzung_stmk": "StWUG.Wohnunterstuetzung.meldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = some .ja ∧ StWUG.Wohnunterstuetzung.meldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = some .nein",
    "kind_fruehkarenz_salzburg_land": "SbgLVBG.Karenz.zweiMonateRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 2, 28⟩ = .ja ∧ SbgLVBG.Karenz.zweiMonateRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 3, 1⟩ = .nein",
    "arbeit_sbg_hospiz_wegfall": "SbgLVBG.Karenz.meldungRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 5, 18⟩ = .ja ∧ SbgLVBG.Karenz.meldungRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 5, 19⟩ = .nein",
    "arbeit_sbg_pflegekarenz_wegfall": "SbgLVBG.Karenz.meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ SbgLVBG.Karenz.meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein",
    "arbeit_ziviltechniker_ruhen": "ZTG.Ausuebung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧ ZTG.Ausuebung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein",
    "arbeit_ziviltechniker_vertretung": "ZTG.Ausuebung.genehmigungNoetig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some false ∧ ZTG.Ausuebung.genehmigungNoetig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = some true",
    "arbeit_ziviltechniker_sitz": "ZTG.Ausuebung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧ ZTG.Ausuebung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein",
    "arbeit_ziviltechniker_wiederaufnahme": "ZTG.Ausuebung.wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = some .ja ∧ ZTG.Ausuebung.wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = some .nein",
    "arbeit_wien_kindergarten_verdacht": "WrKGG.Bewilligung.meldepflichtig .traeger .verdachtKindeswohl = true ∧ WrKGG.Bewilligung.meldepflichtig .organ .verdachtKindeswohl = true ∧ WrKGG.Bewilligung.meldepflichtig .leitung .verdachtKindeswohl = true ∧ WrKGG.Bewilligung.meldepflichtig .betreuungsperson .verdachtKindeswohl = true",
    "arbeit_wien_kindergarten_aenderung": "WrKGG.Bewilligung.meldepflichtig .traeger (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 2⟩)) = true ∧ WrKGG.Bewilligung.meldepflichtig .traeger (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩)) = false ∧ WrKGG.Bewilligung.meldepflichtig .traeger .bezeichnungGeaendert = true ∧ WrKGG.Bewilligung.meldepflichtig .traeger .insolvenzEroeffnungsverfahren = true ∧ WrKGG.Bewilligung.meldepflichtig .traeger .traegerGeaendert = true ∧ WrKGG.Bewilligung.meldepflichtig .traeger .leitungGeaendert = true ∧ WrKGG.Bewilligung.meldepflichtig .leitung .leitungGeaendert = false",
    "arbeit_wien_kindergarten_ueberschreitung": "WrKGG.Aufsicht.ueberschreitung true .ja .ja = .voruebergehendZulaessig ∧ WrKGG.Aufsicht.ueberschreitung false .ja .ja = .unzulaessig",
    "tod_stmk": "StmkLBG.Anzeige.anzeigepflichtig ⟨2026, 3, 1⟩ .anstalt (fun _ => true) .anstaltsleitung = some .ja ∧ StmkLBG.Anzeige.anzeigepflichtig ⟨2026, 3, 1⟩ .wohnsitz (fun _ => true) (.stufe .angehoerigeImHaushalt) = some .ja",
    "tod_ktn": "KtnBStG.Anzeige.anzeigeAn ⟨2026, 3, 1⟩ true = some .sterbeort ∧ KtnBStG.Anzeige.anzeigeAn ⟨2026, 3, 1⟩ false = some .fundort ∧ KtnBStG.Totenbeschau.pflichtige ⟨2026, 3, 1⟩ false (fun _ => true) = some (.gruppe .angehoerige) ∧ KtnBStG.Totenbeschau.pflichtige ⟨2026, 3, 1⟩ true (fun _ => true) = some .leitung",
    "tod_stmk_totgeburt": "StmkLBG.Anzeige.beigezogenePflichtig ⟨2026, 3, 1⟩ true true true = some true",
    "tod_stmk_ueberfuehrung": "StmkLBG.Totenbeschau.ueberfuehrung ⟨2026, 3, 1⟩ .leiche false false = some ⟨true, false, false, false⟩ ∧ StmkLBG.Totenbeschau.ueberfuehrung ⟨2026, 3, 1⟩ .leiche false true = some ⟨false, false, true, false⟩",
    "kind_fruehkarenz_steiermark": "StmkGVBG.Freistellung.bekanntgabeRechtzeitig argKalender ⟨2027, 7, 15⟩ ⟨2027, 5, 15⟩ = .ja ∧ StmkGVBG.Freistellung.bekanntgabeRechtzeitig argKalender ⟨2027, 7, 15⟩ ⟨2027, 5, 16⟩ = .nein",
    "kind_fruehkarenz_salzburg": "SbgGVBG.Freistellung.meldungRechtzeitig argKalender ⟨2027, 4, 19⟩ ⟨2027, 4, 12⟩ = some .ja ∧ SbgGVBG.Freistellung.meldungRechtzeitig argKalender ⟨2027, 4, 19⟩ ⟨2027, 4, 13⟩ = some .nein",
    "kind_tirol_anmeldung": "TKBG.Anmeldung.lage ⟨2027, ⟨2027, 1, 31⟩, false, .anmeldung, false⟩ = .imFenster ∧ TKBG.Anmeldung.lage ⟨2027, ⟨2027, 2, 2⟩, false, .anmeldung, false⟩ = .nachEnde ∧ TKBG.Anmeldung.lage ⟨2027, ⟨2027, 4, 30⟩, true, .anmeldung, false⟩ = .imFenster ∧ TKBG.Anmeldung.lage ⟨2027, ⟨2027, 1, 31⟩, false, .abmeldung, true⟩ = .imFenster ∧ TKBG.Anmeldung.lage ⟨2027, ⟨2027, 1, 31⟩, false, .anmeldung, true⟩ = .nichtErforderlich",
    "kind_tageseltern_salzburg": "SbgKBBG.Tageseltern.einstellungAnzuzeigen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = false ∧ SbgKBBG.Tageseltern.einstellungAnzuzeigen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = true ∧ SbgKBBG.Tageseltern.standorteZulaessig 3 = false",
    "kind_salzburg_genehmigung_antrag": "SbgKBBG.Bewilligung.antragGenehmigung ⟨2027, 4, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 1⟩ .nein .nein = some .ja ∧ SbgKBBG.Bewilligung.antragGenehmigung ⟨2027, 4, 2⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 2⟩ .nein .nein = some .nein ∧ SbgKBBG.Bewilligung.antragTraegerwechsel ⟨2027, 4, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 1⟩ = some .ja",
    "kind_tageseltern_grundausbildung": "SbgKBBG.Tageseltern.grundausbildungsAuflage { SbgKBBG.Tageseltern.musterAusbildung with grundausbildung := false } ⟨2027, 1, 4⟩ 4 = some ⟨some ⟨2028, 1, 4⟩, 2⟩",
    "kind_salzburg_wiederaufnahme": "SbgKBBG.Bewilligung.wiederaufnahmeOhneAntrag ⟨2032, 3, 15⟩ SbgKBBG.Bewilligung.musterEinstellung ⟨2032, 3, 15⟩ true = some .ja ∧ SbgKBBG.Bewilligung.wiederaufnahmeOhneAntrag ⟨2032, 3, 16⟩ SbgKBBG.Bewilligung.musterEinstellung ⟨2032, 3, 16⟩ true = some .nein",
    "aenderung_sozialhilfe_salzburg": "SbgSHG.Rueckerstattung.anzeigepflichtig ⟨2027, 1, 11⟩ true false true = true ∧ SbgSHG.Rueckerstattung.anzeigepflichtig ⟨2027, 1, 11⟩ true false false = false",
    "aenderung_sozialhilfe_noe": "NOeSHAG.Ansprueche.anzeigeRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ .ja = some .ja ∧ NOeSHAG.Ansprueche.anzeigeRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ .ja = some .nein",
    "aenderung_buag_ueberbrueckung": "BUAG.Ueberbrueckungsgeld.verschiebungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 1⟩ = some true ∧ BUAG.Ueberbrueckungsgeld.verschiebungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 2⟩ = some false ∧ BUAG.Ueberbrueckungsgeld.unterbrechungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 1⟩ = some true ∧ BUAG.Ueberbrueckungsgeld.neuerlicherBezugRechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 8, 17⟩ = some true ∧ BUAG.Ueberbrueckungsgeld.neuerlicherBezugRechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 8, 18⟩ = some false",
    "umzug_anmelden": "MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧ MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet",
    "umzug_abmelden": "MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 - 3) = true ∧ MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 3) = true ∧ MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 4) = false",
    "umzug_ummelden": "MeldeG.Meldepflicht.ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = .ja ∧ MeldeG.Meldepflicht.ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein",
    "umzug_unterkunftgeber": "MeldeG.Amtswege.unterkunftgeberFrist true false = some (.tage 14)",
    "umzug_auto": "KFG.Meldungen.aenderungsFolge false false = .anzeigen (.wochen 1) ∧ KFG.Meldungen.aenderungsFolge false true = .keine ∧ KFG.Meldungen.aenderungsFolge true false = .abmelden",
    "umzug_orf": "ORFBeitrG.Meldung.meldeFrist false = some .unverzueglich ∧ ORFBeitrG.Meldung.meldeFrist true = none",
    "umzug_ams": "AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14",
    "umzug_versicherung": "ASVG.Meldungen.meldeFrist .sonstige .wohnsitz = .wochen 2",
    "umzug_schule": "SchUG.Eltern.meldung true true = some .unverzueglich",
    "umzug_auslandsauto": "KFG.AuslaendischesKennzeichen.darfFahren .wohntHier .nein KFG.AuslaendischesKennzeichen.auto false ⟨2027, 4, 10⟩ = some .ja ∧ KFG.AuslaendischesKennzeichen.darfFahren .wohntHier .nein KFG.AuslaendischesKennzeichen.auto false ⟨2027, 4, 11⟩ = some .nein",
    "kind_krankheit_kaernten": "KKBBG.Jahr.krankheitsmeldungPflicht false true = true ∧ KKBBG.Jahr.krankheitsmeldungPflicht true false = true ∧ KKBBG.Jahr.krankheitsmeldungPflicht false false = false",
    "kind_anzeige": "PStG.Anzeige.geburtsanzeigeEnde 100 = 100 + 7",
    "kind_vornamen": "PStG.Vornamen.vornamenFristTage = 40",
    "kind_meldezettel": "MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧ MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet",
    "kind_familienbeihilfe": "FLAG.Familienbeihilfe.ersterBezugsmonat 100 0 = 100 - 60",
    "kind_erhoehte_beihilfe": "FLAG.ErhoehteBeihilfe.zuschlag ⟨2027, 1, 11⟩ true false .ja 12 60 .nein (.bescheinigung .ja) = some .nein ∧ FLAG.ErhoehteBeihilfe.zuschlag ⟨2027, 1, 11⟩ true true .ja 12 60 .nein (.bescheinigung .ja) = some .ja ∧ FLAG.Familienbeihilfe.ersterBezugsmonat 100 0 = 100 - 60",
    "kind_kbg": "KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn (182 + 1) = 1 ∧ KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn 182 = 0",
    "kind_familienzeit": "FamZeitbG.Anspruch.antragRechtzeitig 121 = true ∧ FamZeitbG.Anspruch.antragRechtzeitig 122 = false",
    "kind_papamonat": "VKG.Meldungen.frist .vorankuendigungPapamonat = .monate 3 ∧ VKG.Meldungen.frist .geburt = .unverzueglich ∧ VKG.Meldungen.frist .antrittPapamonat = .wochen 1 ∧ VKG.Meldungen.papamonatMitteilungen true = [.geburt, .antrittPapamonat]",
    "kind_karenz": "MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 5⟩ = true ∧ MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 6⟩ = false ∧ MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 2⟩ = true ∧ MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 3⟩ = false ∧ VKG.Meldungen.frist .karenz = .wochen 8",
    "kind_karenz_teilen": "MSchG.Meldungen.teilungsFrist false 6 = .monateVorEnde 3 ∧ MSchG.Meldungen.teilungsFrist true 2 = .bisEndeSchutzfrist ∧ VKG.Meldungen.teilungsFrist false 6 = .monateVorEnde 3 ∧ VKG.Meldungen.teilungsFrist true 2 = .bisEndeSchutzfrist ∧ MSchG.Meldungen.verlaengerungVorlaufMonate 6 = 3 ∧ MSchG.Meldungen.verlaengerungVorlaufMonate 2 = 2 ∧ VKG.Meldungen.verlaengerungVorlaufMonate 6 = 3 ∧ VKG.Meldungen.verlaengerungVorlaufMonate 2 = 2 ∧ MSchG.Meldungen.spaeterAntrittVorlaufMonate false = some 3 ∧ VKG.Meldungen.spaeterAntrittVorlaufMonate false = some 3",
    "arbeit_ooe_bescheinigung": "OoeLVBG.Bezuege.bescheinigungNoetig true 4 false = true ∧ OoeLVBG.Bezuege.bescheinigungNoetig true 3 false = false ∧ OoeLVBG.Bezuege.bescheinigungNoetig true 1 true = true ∧ OoeLVBG.Bezuege.bezuegeEntfallen .ja .nein = .ja",
    "arbeit_ooe_nebenbeschaeftigung": "OoeLVBG.Nebenbeschaeftigung.ansuchenNoetig ⟨2026, 12, 28⟩ [40001] false = some true ∧ OoeLVBG.Nebenbeschaeftigung.ansuchenNoetig ⟨2026, 12, 28⟩ [40000] false = some false ∧ OoeLVBG.Nebenbeschaeftigung.ansuchenNoetig ⟨2026, 12, 28⟩ [40001] true = some false",
    "heirat_melderegister": "MeldeG.Amtswege.aenderungsFrist false = none ∧ MeldeG.Amtswege.aenderungsFrist true = some (.monate 1)",
    "heirat_auto": "KFG.Meldungen.aenderungsFolge false true = .keine",
    "heirat_gemeindedienst_steiermark": "StmkGVBG.Aufnahme.anzeigeRechtzeitig .keine Grundlagen.Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧ StmkGVBG.Aufnahme.anzeigeRechtzeitig .keine Grundlagen.Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein",
    "heirat_reisepass": "PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ { eintragungUnrichtig := true } ⟨2027, 1, 1⟩ = true ∧ PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ {} ⟨2027, 1, 1⟩ = false",
    "familienbeihilfe_meldefrist": "FLAG.Rueckforderung.meldefristEnde kalender2026 ⟨2026, 11, 4⟩ = some (tagNr 2026 12 4)",
    "heirat_pension": "ASVG.Meldungen.meldeFrist .pension .bezug = .wochen 2",
    "arbeit_unfallversicherung": "ASchG.Arbeitnehmerpflichten.unfallVersicherungMelden true 0 = .ja ∧ ASchG.Arbeitnehmerpflichten.unfallVersicherungMelden false 4 = .ja ∧ ASchG.Arbeitnehmerpflichten.unfallVersicherungMelden false 2 = .nein ∧ ASchG.Arbeitnehmerpflichten.unfallmeldungSicherBis ⟨2027, 3, 10⟩ = ⟨2027, 3, 15⟩",
    "arbeit_sicherheitsvertrauensperson": "ASchG.Sicherheitsvertrauenspersonen.pflicht ⟨11, false⟩ = true ∧ ASchG.Sicherheitsvertrauenspersonen.pflicht ⟨10, false⟩ = false ∧ ASchG.Arbeitsschutzausschuss.vertrauenspersonMeldenBis ⟨2027, 3, 1⟩ = ⟨2029, 2, 28⟩",
    "arbeit_gefaehrliche_stoffe": "ASchG.ArbeitsstoffeErsetzen.meldung .krebserzeugend true true = .vorBeginn ∧ ASchG.ArbeitsstoffeErsetzen.meldung (.biologisch .zwei) true true = .dreissigTageVorher ∧ ASchG.ArbeitsstoffeErsetzen.meldenBis ⟨2027, 3, 1⟩ = ⟨2027, 1, 30⟩",
    "arbeit_asbest": "ASchG.ArbeitsstoffeErsetzen.asbestMelden .nein .ja .ja = .ja ∧ ASchG.ArbeitsstoffeErsetzen.asbestMelden .ja .ja .ja = .nein",
    "arbeit_keime_zwischenfall": "ASchG.ArbeitsstoffeErsetzen.zwischenfallMelden .drei .ja = .ja ∧ ASchG.ArbeitsstoffeErsetzen.zwischenfallMelden .vier .ja = .ja ∧ ASchG.ArbeitsstoffeErsetzen.zwischenfallMelden .zwei .ja = .nein",
    "arbeit_nachweis_entzug": "ASchG.Fachkenntnisse.melden true .ja = .ja ∧ ASchG.Fachkenntnisse.melden true .nein = .nein ∧ ASchG.Fachkenntnisse.melden false .ja = .nein",
    "arbeit_baustelle": "ASchG.Meldungen.zuMelden ⟨6, .anderes, false, .keine, .nein⟩ = .ja ∧ ASchG.Meldungen.zuMelden ⟨5, .anderes, false, .keine, .nein⟩ = .nein ∧ ASchG.Meldungen.zuMelden ⟨1, .anderes, false, .keine, .ja⟩ = .ja ∧ ASchG.Meldungen.zuMelden ⟨20, .maler, true, .keine, .nein⟩ = .nein ∧ ASchG.Meldungen.meldenBis ⟨2027, 4, 12⟩ false = ⟨2027, 4, 5⟩",
    "arbeit_schwerer_unfall": "ASchG.Meldungen.unverzueglichMelden .schwererArbeitsunfall false = true ∧ ASchG.Meldungen.unverzueglichMelden .toedlicherArbeitsunfall false = true ∧ ASchG.Meldungen.unverzueglichMelden .schwererArbeitsunfall true = false",
    "arbeit_stoffe_neu_melden": "ASchG.ArbeitsstoffeErsetzen.neuMelden .ja .ja = .ja ∧ ASchG.ArbeitsstoffeErsetzen.neuMelden .ja .nein = .nein ∧ ASchG.ArbeitsstoffeErsetzen.asbestNeuMelden .ja .ja = .ja",
    "arbeit_unfall": "ASchG.Arbeitnehmerpflichten.verstoss .nichtGemeldet = true ∧ ASchG.Arbeitnehmerpflichten.verstoss .beinaheunfallNichtGemeldet = true",
    "arbeit_krankmeldung": "EFZG.Meldung.meldeFrist = .unverzueglich ∧ EFZG.Krankenstand.entgeltTageNachSaeumnis 10 3 = 7",
    "arbeit_schwanger": "MSchG.Meldungen.schwangerschaftsFrist = .unverzueglich",
    "arbeit_achtwochen": "MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 16⟩ = true ∧ MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 22⟩ = true ∧ MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 15⟩ = false ∧ MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 23⟩ = false",
    "arbeit_dienstreise_erkrankung": "ASVG.Leistungszustaendigkeit126.meldungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 2⟩ = .ja ∧ ASVG.Leistungszustaendigkeit126.meldungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 3⟩ = .nein",
    "arbeit_zuverdienst": "AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt false .ja = .nein ∧ AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt true .ja = .ja",
    "arbeit_aenderung": "AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14",
    "arbeit_ausland": "AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 ∧ AlVG.Ruhen.auslandNachsicht false .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nein ∧ AlVG.Ruhen.auslandNachsicht true .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja",
    "arbeit_gewebe_reaktion": "GSG.Anwender.meldung ⟨2027, 1, 1⟩ true false false .ja = some [.gewebebank] ∧ GSG.Anwender.meldung ⟨2027, 1, 1⟩ true false true .ja = some [.entnahmeeinrichtung]",
    "arbeit_karenz_pflege_ooe": "OoeLVBG.KarenzurlaubPflege.meldungRechtzeitig .art5 ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧ OoeLVBG.KarenzurlaubPflege.meldungRechtzeitig .art5 ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein",
    "arbeit_selbstaendig": "GSVG.Meldung.meldeFrist true false = some (.monate 1) ∧ BAO.Anzeigen.anzeigeFrist true false = some (.monate 1)",
    "arbeit_umweltschaden": "Umwelthaftung.strafeMitGericht .zeitlichNichtAusgeschlossen .verstaendigung .nein = .rahmenBisZu 3500",
    "kind_pflegekind_anzeige_ktn": "KKJHG.Pflege.uebernahmeAnzeige true ⟨2027, 1, 4⟩ = some .unverzueglich",
    "leistungen_kbg": "KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 14) .ja = .ja ∧ KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 15) .ja = .nein",
    "leistungen_pflegegeld": "BPGG.AnrechnungRuhenRueckforderung.anzeigeEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30)",
    "leistungen_pension": "ASVG.Meldungen.meldeFrist .pension .erwerb = .tage 7 ∧ ASVG.Meldungen.meldeFrist .krankenWochenRehaWiedereingliederung .erwerb = .tage 7 ∧ ASVG.Meldungen.meldeFrist .knappschaftOderWaisenpension .erwerb = .wochen 2",
    "leistungen_ausgleichszulage": "ASVG.Meldungen.ausgleichszulageFrist .pension .bezug = .wochen 2 ∧ ASVG.Meldungen.ausgleichszulageFrist .pension .erwerb = .tage 7",
    "leistungen_selbstversicherung_kindpflege": "ASVG.FreiwilligeVersicherung16.wegfallAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ ASVG.FreiwilligeVersicherung16.wegfallAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein",
    "leistungen_selbstversicherung_pflege": "ASVG.FreiwilligeVersicherung16.pflegeEndeMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ ASVG.FreiwilligeVersicherung16.pflegeEndeMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein",
    "leistungen_studienbeihilfe": "StudFG.Meldung.meldeFrist false false true = some (.wochen 2)",
    "leistungen_stmk_kostenzuschuss": "StKJHG.Kostentragung.meldepflicht ⟨2027, 1, 11⟩ true = .ja ∧ StKJHG.Kostentragung.meldepflicht ⟨2027, 1, 11⟩ false = .offen",
    "tod_anzeige": "PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoFr kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = true ∧ PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoSa kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = false",
    "tod_waffen": "WaffG.Meldungen.erbfallFrist true false false = some .unverzueglich",
    "tod_kind": "KBGG.MitteilungBerichtigungRueckforderung.absehenTod .art5 (Grundlagen.Fristende.argKalender .nein) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis) (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 31) false = .abzusehen",
    "tod_auto": "KFG.Meldungen.todFrist = none",
    "tod_miete": "MRG.Eintritt.trittEin {} { verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja, verzichtetBinnen14Tagen := true } = .nein ∧ MRG.Eintritt.trittEin {} { verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja } = .ja",
    "fund_anzeige": "ABGB.Fund.anzeigepflicht 1001 false false = true ∧ ABGB.Fund.anzeigepflicht 1000 false false = false",
    "fund_schenkung": "BAO.Schenkungsmeldung.grenzeCent (.ehegatte false) = 5000000 ∧ BAO.Schenkungsmeldung.grenzeCent .sonstige = 1500000 ∧ BAO.Schenkungsmeldung.fristEndeTag kalender2026 ⟨2026, 1, 15⟩ = tagNr 2026 4 15 ∧ BAO.Schenkungsmeldung.fristBeginn BAO.Schenkungsmeldung.tochter2 = some ⟨2026, 10, 20⟩",
    "fund_schaden": "VersVG.Anzeige.anzeigeFrist = .unverzueglich",
    "fund_doppelversicherung": "VersVG.Doppelversicherung.richtigGemeldet true true true = true ∧ VersVG.Doppelversicherung.richtigGemeldet false true true = false ∧ VersVG.Doppelversicherung.richtigGemeldet true false true = false ∧ VersVG.Doppelversicherung.richtigGemeldet true true false = false",
    "fund_verkauf": "VersVG.Veraeusserung.leistung { VersVG.Veraeusserung.vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 14⟩ } = some .voll ∧ VersVG.Veraeusserung.leistung { VersVG.Veraeusserung.vergessen with einfluss := .eintritt, tag := ⟨2026, 10, 15⟩ } = some .nichts ∧ VersVG.Transport.mussMelden .verkauf = some false ∧ VersVG.Tier.vertragEndet .kauf false = .ja",
    "fund_brand": "VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 8⟩ false = .ja ∧ VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ false = .nein ∧ VersVG.Feuer.rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ true = .ja",
    "fund_hagel": "VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 10⟩ false = .ja ∧ VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 13⟩ false = .nein ∧ VersVG.Hagel.rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 13⟩ true = .ja",
    "fund_tier": "VersVG.Tier.mussMelden true true false = true ∧ VersVG.Tier.mussMelden true false true = true ∧ VersVG.Tier.mussMelden true false false = false ∧ VersVG.Tier.mussMelden false true true = false",
    "fund_schiff": "VersVG.Schiff.mussMelden true true false = true ∧ VersVG.Schiff.mussMelden true false false = false ∧ VersVG.Schiff.mussMelden false true true = false",
    "tod_lebensversicherung": "VersVG.Leben.rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 9⟩ false = .ja ∧ VersVG.Leben.rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 10⟩ false = .nein ∧ VersVG.Leben.rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ true = .ja ∧ VersVG.Leben.meldepflichtiger true true = .berechtigter",
    "tod_noe": "NOeBestG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ true false = some true ∧ NOeBestG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ true true = some false",
    "tod_ooe": "OoeLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => true) = some (some .angehoerigeImHaushalt) ∧ OoeLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ .einrichtung (fun _ => true) = some (some .leitungEinrichtung)",
    "tod_sbg": "SbgLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ false .wohnung (fun _ => true) = some (.trifft .angehoerigeImHaushalt) ∧ SbgLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ true .wohnung (fun _ => true) = some .nichtNachAbs1 ∧ SbgLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ false .sonst (fun _ => false) = some (.trifft .finder) ∧ SbgLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ false .wohnung (fun _ => false) = some .finderNachLesart",
    "tod_vbg": "VbgBestG.Leiche.todfallsanzeige ⟨2026, 3, 1⟩ false true false false false = some ⟨.angehoerigeImHaushalt, [.buergermeisterSterbeort, .totenbeschauer], .unverzueglich⟩",
    "tod_noe_bestattung": "NOeBestG.Grabstellen.bestattungAnzeigenVon ⟨2026, 3, 1⟩ false = some .benuetzungsberechtigte ∧ NOeBestG.Grabstellen.bestattungAnzeigenVon ⟨2026, 3, 1⟩ true = some .naheAngehoerige",
    "tod_noe_denkmal": "NOeBestG.Grabstellen.untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧ NOeBestG.Grabstellen.untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein",
    "tod_bgld_grabarbeit": "BgldLBG.Anlagen.grabarbeitStrafbar ⟨2026, 3, 1⟩ true false false = some true ∧ BgldLBG.Anlagen.grabarbeitStrafbar ⟨2026, 3, 1⟩ true true false = some false",
    "fund_haftpflicht": "VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .vorfall ⟨2026, 10, 6⟩ ⟨2026, 10, 13⟩ false = .ja ∧ VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .forderung ⟨2026, 10, 6⟩ ⟨2026, 10, 14⟩ false = .nein ∧ VersVG.HaftpflichtMeldung.rechtzeitigGemeldet .verfahren ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ false = .nein ∧ VersVG.HaftpflichtMeldung.mussMelden .forderung [.vorfall] = .ja",
    "fund_geschaedigt": "VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ ⟨2026, 10, 20⟩ false (.text true) = .ja ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ ⟨2026, 10, 21⟩ false (.text true) = .offen ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ false ⟨2026, 10, 6⟩ ⟨2026, 10, 21⟩ ⟨2026, 10, 21⟩ false (.text true) = .nein ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2020, 1, 1⟩ true ⟨2026, 10, 5⟩ ⟨2026, 10, 19⟩ ⟨2026, 10, 19⟩ false (.text true) = .nein ∧ VersVG.Geschaedigter.rechtzeitigGemeldet ⟨2010, 1, 1⟩ false ⟨2026, 10, 5⟩ ⟨2026, 10, 6⟩ ⟨2026, 10, 6⟩ true (.text true) = .nein",
    "fund_unfall": "VersVG.Anzeige.anzeigeFrist = .unverzueglich ∧ VersVG.Unfall.meldepflichtiger false = .kunde ∧ VersVG.Unfall.meldepflichtiger true = .dritter ∧ VersVG.UnfallInvaliditaet.rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 1⟩, false, false, false, false⟩ = some .ja ∧ VersVG.UnfallInvaliditaet.rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 2⟩, false, false, false, false⟩ = some .nein",
    "fund_waffe": "WaffG.WaffenFinden.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ .ja = .ja ∧ WaffG.WaffenFinden.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ .ja = .nein ∧ (WaffG.WaffenFinden.Fund.schusswaffe .b).pflicht = .anzeigenUndAbliefern ∧ WaffG.WaffenFinden.Fund.kriegsmaterial.pflicht = .nurMelden",
    "waffe_weitergegeben": "(WaffG.UeberlassenKategorieB.Weg.geborgt 4).pflicht = .beideMelden ∧ (WaffG.UeberlassenKategorieB.Weg.geborgt 3).pflicht = .beideHebenDatenAuf ∧ WaffG.GewehreKategorieC.Verbleib.insAusland.melden = .ja ∧ WaffG.GewehreKategorieC.Verbleib.vernichtet.melden = .ja ∧ WaffG.GewehreKategorieC.Verbleib.aufReise.melden = .nein",
    "waffe_griffstueck": "WaffG.AlteWaffenBehalten.teilRechtzeitig ⟨2027, 4, 28⟩ = .ja ∧ WaffG.AlteWaffenBehalten.teilRechtzeitig ⟨2027, 4, 29⟩ = .nein ∧ WaffG.AlteWaffenBehalten.Teil.kategorieB.meldestelle = .waffenbehoerde ∧ WaffG.AlteWaffenBehalten.Teil.kategorieC.meldestelle = .haendler ∧ WaffG.AlteWaffenBehalten.Teil.kriegsmaterial.meldestelle = .verteidigungsminister",
    "fund_passverlust": "PassG.Meldung.verlustSchritt false = .verlustBekanntgeben ∧ PassG.Meldung.verlustSchritt true = .anzeigebestaetigungVorlegen",
    "verlust_unverzueglich": "FSG.Meldungen.verlustFrist = .unverzueglich ∧ KFG.Meldungen.verlustFrist = .unverzueglich ∧ PassG.Meldung.wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 1, 1⟩ = some .unverzueglich ∧ PassG.Meldung.vorlageZurEntwertung true = true ∧ NAG.Meldungen.verlustFrist = .unverzueglich ∧ WaffG.Meldungen.verlustFrist = .unverzueglich",
    "unfall_geborgtes_auto": "KFG.AmSteuer.unfallMelden false none = true ∧ KFG.AmSteuer.unfallMelden true none = false",
    "verkauf_umgebautes_auto": "KFG.Typenschein.beimVerkauf true = .abliefern ∧ KFG.Typenschein.beimVerkauf false = .weitergeben",
    "unfall_blechschaden": "(StVO.Unfall.pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .keiner, amtlicheAufnahme := false }).polizeiOhneAufschub = .ja ∧ (StVO.Unfall.pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .zettelAmFahrzeug, amtlicheAufnahme := false }).polizeiOhneAufschub = .ja ∧ (StVO.Unfall.pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .gegenseitig, amtlicheAufnahme := false }).polizeiOhneAufschub = .nein",
    "umbau_auto": "KFG.Tuning.mussAnzeigen true .besitzerBeimUmbau = .ja ∧ KFG.Tuning.mussAnzeigen true .spaetererKaeufer = .nein ∧ KFG.Tuning.anzeigepflichtig .ja false = .ja ∧ KFG.Tuning.anzeigepflichtig .ja true = .nein",
    "verlust_zulassungsschein": "KFG.Zulassungsschein.neuBeantragen ⟨true, false, false⟩ = true ∧ KFG.Zulassungsschein.alterSchein true = .abliefern",
    "jagd_abschuss_stmk": "StmkJagdG.Abschuss.meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 2⟩ = some .ja ∧ StmkJagdG.Abschuss.meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 3⟩ = some .offen ∧ StmkJagdG.Abschuss.meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 5⟩ = some .nein",
    "jagd_abschuss_tirol": "TirJagdG.Abschuss.meldungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 11⟩ = some .ja ∧ TirJagdG.Abschuss.meldungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 13⟩ = some .nein",
    "jagd_abschuss_sbg": "SbgJagdG.Abschuss.meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 6⟩ = some .ja ∧ SbgJagdG.Abschuss.meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 7⟩ = some .offen ∧ SbgJagdG.Abschuss.meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ = some .nein",
    "jagd_abschuss_ktn": "KtnJG.Abschuss.meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ false = some .ja ∧ KtnJG.Abschuss.meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ false = some .nein",
    "jagd_krankes_wild_sbg": "SbgJagdG.Abschuss.notfallMeldeStellen ⟨2026, 5, 1⟩ false = some [.hegemeister] ∧ SbgJagdG.Abschuss.notfallMeldeStellen ⟨2026, 5, 1⟩ true = some [.hegemeister, .jagdbehoerde]",
    "jagd_krankes_wild_ktn": "KtnJG.Abschuss.notfallAnzeigeStellen ⟨2026, 5, 1⟩ = some [.bezirksverwaltungsbehoerde, .bezirksjaegermeister]",
    "jagd_abschuss_ooe": "OoeJagdG.Abschuss.meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 15⟩ = some .ja ∧ OoeJagdG.Abschuss.meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 16⟩ = some .nein",
    "jagd_abschuss_vbg": "VbgJagdG.Abschuss.meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 11⟩ = some .ja ∧ VbgJagdG.Abschuss.meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 12⟩ = some .nein",
    "jagd_unverzueglich_noe": "NOeJagdG.Abschuss.unverzueglicheMeldungen true false false = [.abschussliste] ∧ NOeJagdG.Abschuss.unverzueglicheMeldungen true false true = [.abschussliste, .bezirksverwaltungsbehoerde]",
    "jagd_unverzueglich_bgld": "BgldJagdG.Abschuss.unverzueglicheMeldungen false = [.abschussliste] ∧ BgldJagdG.Abschuss.unverzueglicheMeldungen true = [.abschussliste, .bezirksverwaltungsbehoerde]",
    "fischen_fangverzeichnis_sbg": "SbgFischG.Bewirtschaftung.fangverzeichnisRechtzeitig 2027 ⟨2028, 1, 31⟩ = some .ja ∧ SbgFischG.Bewirtschaftung.fangverzeichnisRechtzeitig 2027 ⟨2028, 2, 1⟩ = some .nein",
    "fischen_ausfang_gast_sbg": "SbgFischG.Bewirtschaftung.gastAusfangErfuellt ⟨2027, 6, 1⟩ true true false = some false ∧ SbgFischG.Bewirtschaftung.gastAusfangErfuellt ⟨2027, 6, 1⟩ true true true = some true",
    "fischen_verstaendigung_vbg": "VbgFischG.Erlaubnis.inanspruchnahme ⟨2027, 6, 1⟩ .fischfangberechtigte .betreten { VbgFischG.Erlaubnis.musterLage with eingefriedet := true } = some .nein ∧ VbgFischG.Erlaubnis.inanspruchnahme ⟨2027, 6, 1⟩ .fischfangberechtigte .betreten { VbgFischG.Erlaubnis.musterLage with eingefriedet := true, verstaendigt := true } = some .ja",
    "fischen_jahreslizenz_tir": "TirFischG.jahreslizenzMeldung 2026 ⟨2027, 1, 15⟩ = some .ja ∧ TirFischG.jahreslizenzMeldung 2026 ⟨2027, 1, 16⟩ = some .nein",
    "haus_rauchfang_bekanntgabe_noe": "NOeFwG.Rauchfang.bekanntgabeErfuellt ⟨2027, 1, 1⟩ true false .nein = some .nein ∧ NOeFwG.Rauchfang.bekanntgabeErfuellt ⟨2027, 1, 1⟩ false true .ja = some .ja ∧ NOeFwG.Rauchfang.bekanntgabeErfuellt ⟨2027, 1, 1⟩ false false .nein = some .ja",
    "haus_rauchfang_bekanntgabe_ooe": "OoeLuftEG.Kehrpflicht.anzeigePflicht true false = true ∧ OoeLuftEG.Kehrpflicht.anzeigePflicht false true = true ∧ OoeLuftEG.Kehrpflicht.anzeigePflicht false false = false",
    "haus_rauchfang_nichtbenuetzung_noe": "NOeFwG.Rauchfang.nichtbenuetzungAngezeigt ⟨2027, 1, 1⟩ true false = some false ∧ NOeFwG.Rauchfang.nichtbenuetzungAngezeigt ⟨2027, 1, 1⟩ true true = some true",
    "haus_aufzug_unfall_ktn": "KtnAG.Betriebskontrolle.meldung ⟨2027, 1, 1⟩ false true false = some ⟨true, true, true⟩ ∧ KtnAG.Betriebskontrolle.meldung ⟨2027, 1, 1⟩ true true false = some ⟨false, false, false⟩",
    "haus_pflegeeinrichtung_ooe": "OoeSHG.Einrichtungen.meldepflichtig ⟨false, false, 3, true⟩ ⟨2027, 1, 1⟩ = some true ∧ OoeSHG.Einrichtungen.meldungRechtzeitig .aufnahme ⟨2027, 3, 1⟩ ⟨2027, 1, 4⟩ = some .ja ∧ OoeSHG.Einrichtungen.meldungRechtzeitig .aufnahme ⟨2027, 3, 1⟩ ⟨2027, 1, 5⟩ = some .nein ∧ OoeSHG.Einrichtungen.meldungRechtzeitig .einstellung ⟨2027, 6, 1⟩ ⟨2027, 3, 9⟩ = some .ja ∧ OoeSHG.Einrichtungen.meldungRechtzeitig .einstellung ⟨2027, 6, 1⟩ ⟨2027, 3, 10⟩ = some .nein",
    "arbeit_psychotherapie_dienstleistung": "PsychThG.Dienstleistung.beginnZulaessig ⟨true, false, .nein, .keine⟩ = .nein ∧ PsychThG.Dienstleistung.beginnZulaessig ⟨true, false, .ja, .keine⟩ = .ja ∧ PsychThG.Dienstleistung.meldungDeckt ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ false = some .nein",
    "arbeit_tanzschule_ruhen_stmk": "StmkTanzG.Betrieb.ruhendmeldungRechtzeitig ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧ StmkTanzG.Betrieb.ruhendmeldungRechtzeitig ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein",
    "arbeit_psychotherapie_ende": "PsychThG.Pflichten.meldungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 2, 12⟩ = some .ja ∧ PsychThG.Pflichten.meldungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 2, 13⟩ = some .nein",
}

# SHA-256 (10 Stellen) je Tabellenzeile in Seitenreihenfolge. Wer eine Zeile ändert, ändert sie hier mit (nach neuem Lesen).
SOLL_ZEILEN: list[str] = ["d904e5c57b", "2ec30970c0", "a3bc44c180", "441ae91afb", "1dd3119597", "3dc5bcec56", "c7082c88a2", "a1f524109a", "d4bfe4b3d4", "4d237190bb", "2e6e1830e5", "bdc849ad14", "d9f0a6b8a4", "5cc1e9a8a7", "cc82314d76", "369fa77755", "c1e5bdb39b", "4d5c71ee2c", "23ddac8a70", "aa5180a0ec", "d835f8ed85", "2ba4d37968", "e45a3af7da", "5b13f87fb8", "34b4ee41c6", "9015acd27c", "476a44df1c", "d1ebc9c98e", "ac4b2efa72", "d66e54deec", "b2f52f0fc1", "01aa3c137e", "9e6a22ab77", "1c2ec8adc7", "78483890fc", "99684e5262", "b8344f016c", "0fed6e0af9", "8b33fc5cfc", "00a8e8fb8a", "3861d8ac55", "eb722d772c", "8ea0fe411c", "f65828ae64", "f1138c623a", "1691afa48c", "e7a7b062b4", "8c020a1797", "f85668b710", "167b6f7ef9", "af1be92fd5", "c93ad4afec", "df7b4e5189", "1aabe74322", "9ac2f94eca", "2448312497", "6beb231644", "785d1ede0a", "2dfd396f86", "ed9851b247", "634e9a5d85", "5eb79cfa2d", "f126b4ee05", "5ee6d8456f", "afafd0d086", "69f31890e3", "ea255ec9ed", "591bec79ed", "5adc9ec501", "4e18093547", "7a69eca2d6", "7c9779045c", "c211b01076", "8408aadc5e", "b6a709b07e", "22720d7763", "bef9b1d406", "937502e634", "37d7c845e8", "9fb1e35d35", "825b710cda", "ed2d94250b", "8a717e8fe5", "9da68adb90", "2dbfba857b", "6f1eaed117", "0d69919e4d", "15cbfbab6a", "3448ec9dca", "1c99668990", "694b0192ba", "0d4ee66c58", "1d18a51169", "cb65f34e68", "354a9d4bf5", "150604934e", "9d67d5e2ed", "79603e5bea", "d73f302eaa", "e60777f5e5", "57148356d5", "8fb695fed1", "f17c0e5227", "b91a648d2e", "2803ff97b1", "63c56956b0", "4aeccc3311", "3e038eaf50", "92025e55b2", "9556515eb5", "2e615041b2", "943dd1a0f2", "4132dba439", "7f5be738bf", "5015882d62", "20599afba2", "f05f1a48d1", "5a9b9289b2", "12a1d302a9", "fedbbbe9d8", "0cfadbd2eb", "ea43a9e908", "31ad650f14", "d7a7ac5b10", "39ed2864dc", "380fa1cd18", "a1a9580a6f", "bcd68fe08b", "8bb65e9a3e", "b15e8b7059", "ff909230d1", "c452d7bade", "654fc5f180", "67e2e18f0a", "4cedf0c2bb", "53e5779079", "711acfcc5f", "58bcfecd1f", "0881ee1823", "741cd3efe5", "914b6e08c9", "52c99e6623", "19e20aefd9", "ae2b53e6f0", "6872a792bf", "33ac823a13", "cd2c01e21a", "12e39b79b5", "c37f571bba", "485192bbeb", "e90dd62589", "719dc4076b", "b8d0ad9585", "42572daedf", "93b96c28a1", "258c5ba0ab", "aa1068b957", "948dee5be4", "8edf205135", "237fc25db9", "9aa74ab7cd", "63284fc690", "217421793d", "f5984ebfe7", "e667de6c4a", "61a0561617", "74f49e5969", "4a066f816e", "28ddd66c8f"]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Zahlen).
SOLL_REST = "e68d8afb26"


def summe(s: str) -> str:
    return hashlib.sha256(s.encode("utf-8")).hexdigest()[:10]


def abschnitte() -> list[tuple[str, list[str]]]:
    aus = []
    for block in re.split(r"^## ", SEITE, flags=re.M)[1:]:
        titel, rest = block.split("\n", 1)
        aus.append((titel, [z for z in rest.split("\n") if z.startswith("|")]))
    return aus


def main() -> None:
    fehler: list[str] = []
    abs_ = abschnitte()
    if [t for t, _ in abs_] != ABSCHNITTE:
        fehler.append(f"Abschnitte: {[t for t, _ in abs_]}")
    zeilen: list[tuple[int, int, str]] = []
    for i, (titel, tz) in enumerate(abs_):
        if tz[:2] != [KOPF, "|---|---|---|---|---|"]:
            fehler.append(f"{titel}: Spaltenköpfe geändert")
        if i < len(ZEILEN_JE_ABSCHNITT) and len(tz) - 2 != ZEILEN_JE_ABSCHNITT[i]:
            fehler.append(f"{titel}: {len(tz) - 2} Zeilen statt {ZEILEN_JE_ABSCHNITT[i]}")
        zeilen += [(i, n, z) for n, z in enumerate(tz[2:], 1)]
    rest = "\n".join(z for z in SEITE.split("\n") if not z.startswith("|"))
    if "--summen" in sys.argv:
        print([summe(z) for _, _, z in zeilen])
        print(summe(rest))
        return
    if [summe(z) for _, _, z in zeilen] != SOLL_ZEILEN:
        neu = [summe(z) for _, _, z in zeilen]
        ab = [f"{ABSCHNITTE[a]} Zeile {n}" for k, (a, n, _) in enumerate(zeilen) if k >= len(SOLL_ZEILEN) or SOLL_ZEILEN[k] != neu[k]]
        fehler.append(f"Tabellenzeilen geändert: {ab[:6]} (Anzahl {len(neu)} statt {len(SOLL_ZEILEN)})")
    if summe(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")

    for a, n, z in zeilen:
        zellen = [c.strip() for c in z.strip("|").split(" | ")]
        if len(zellen) != 5:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: {len(zellen)} Zellen")
            continue
        _, _, wann, _, gesetz = zellen
        satz = AUS_MODUL.get((a, n))
        if satz is None:
            if (a, n) not in SOLL_NUR_RIS:
                fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: weder Satz noch als reine RIS-Zeile geführt")
            continue
        name, im_satz, im_text = satz
        m = re.search(rf"^theorem {name}\b.*?(?=^/--|^theorem|^/-!|^end )", MODUL, re.M | re.S)
        if not m or im_satz not in m.group(0):
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: Satz {name} enthält `{im_satz}` nicht")
        if im_text not in wann:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: „{im_text}“ fehlt in „Bis wann“")
        if "[Modell](" not in gesetz:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: kein Modell-Verweis")

    ist = {n: " ".join(a.split()) for n, a in re.findall(r"^theorem (\w+)\s*:\s*(.*?)\s*:=\s*by\b", MODUL, re.M | re.S)}
    for name in sorted(set(ist) | set(SOLL_SAETZE)):
        if ist.get(name) != SOLL_SAETZE.get(name):
            fehler.append(f"Satz {name}: Aussage weicht von SOLL_SAETZE ab")
    # `bekannt` zählt mit: eine Zeile darf auf die schon kundgemachte nächste Fassung zeigen, damit der Link nach dem Stichtag stimmt.
    stand = {d for p in (ROOT / "stand").glob("*.json")
             for e in json.loads(p.read_text(encoding="utf-8")).get("normen", [])
             for d in [e["dokumentnummer"], *([e["bekannt"]] if isinstance(e.get("bekannt"), str) else e.get("bekannt", []))]}
    for url, nor1, nor2 in re.findall(r"\((https://www\.ris\.bka\.gv\.at/Dokumente/(?:Bundes|Landes)normen/((?:NOR|L[A-Z]{2})\d+)/((?:NOR|L[A-Z]{2})\d+)\.html)\)", SEITE):
        if nor1 != nor2 or nor1 not in stand:
            fehler.append(f"RIS-Adresse: {url} (nicht in stand/ oder Nummern verschieden)")
    for url in re.findall(r"\]\((https?://[^)]*)\)", SEITE):
        if not re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/(?:Bundesnormen/NOR\d+/NOR\d+|Landesnormen/L[A-Z]{2}\d+/L[A-Z]{2}\d+)\.html", url):
            fehler.append(f"fremde oder unvollständige Adresse: {url}")
    for pfad in re.findall(r"\]\((AustrianLawLean/[^)]*)\)", SEITE):
        if not (ROOT / pfad).is_file():
            fehler.append(f"Modul fehlt: {pfad}")

    if fehler:
        print("\n".join(fehler))
        sys.exit(1)
    print(f"OK: meldepflichten.md, {len(zeilen)} Zeilen gegen Meldepflichten/Uebersicht.lean und Prüfsummen")


if __name__ == "__main__":
    main()
