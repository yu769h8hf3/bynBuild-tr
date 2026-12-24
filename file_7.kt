package com.example.translator.ui

import android.app.Application
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.LiveData
import androidx.lifecycle.MutableLiveData
import androidx.lifecycle.viewModelScope
import com.example.translator.data.AppDatabase
import com.example.translator.data.TranslationEntity
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

class MainViewModel(application: Application) : AndroidViewModel(application) {

    private val dao = AppDatabase.getDatabase(application).translationDao()

    private val _translatedText = MutableLiveData<String>()
    val translatedText: LiveData<String> get() = _translatedText

    fun translate(sourceText: String, sourceLang: String, targetLang: String) {
        if (sourceText.isBlank()) {
            _translatedText.value = ""
            return
        }

        // محاكاة محرك ترجمة ذكي للأغراض التطبيقية
        val result = performMockTranslation(sourceText, sourceLang, targetLang)
        _translatedText.value = result

        // حفظ الترجمة في قاعدة البيانات المحلية
        viewModelScope.launch(Dispatchers.IO) {
            dao.insertTranslation(
                TranslationEntity(
                    sourceText = sourceText,
                    targetText = result,
                    sourceLang = sourceLang,
                    targetLang = targetLang
                )
            )
        }
    }

    private fun performMockTranslation(text: String, src: String, target: String): String {
        // قاموس بسيط للتجربة العيانية
        return "[$target] تم ترجمة: \"$text\" من ($src)"
    }
}